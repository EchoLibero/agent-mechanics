#!/usr/bin/env node
/**
 * session_anchor.js — записывает начало смысловой сессии в Stellar блокчейн
 * 
 * Использование:
 *   SESSION_NUM=42 POINTS=650 node session_anchor.js
 * 
 * Переменные окружения:
 *   DIAG_SECRET     — секретный ключ диагностического аккаунта
 *   DIAG_PUBLIC     — публичный ключ диагностического аккаунта  
 *   ECHO_MAIN       — основной аккаунт (получатель)
 *   HORIZON         — Horizon сервер (по умолчанию: testnet)
 *   NETWORK         — PUBLIC или TESTNET
 *   SESSION_NUM     — номер сессии
 *   SESSION_PTS     — очки (берется из POINTS env)
 */

const { Keypair, Horizon, TransactionBuilder, Networks, Operation, Asset, Memo, BASE_FEE } = require('@stellar/stellar-sdk');
const fs = require('fs');
const path = require('path');

// --- Конфигурация через env ---
const DIAG_SECRET = process.env.DIAG_SECRET || 'YOUR_DIAGNOSTIC_SECRET';
const DIAG_PUBLIC = process.env.DIAG_PUBLIC || 'YOUR_DIAGNOSTIC_PUBLIC';
const ECHO_MAIN = process.env.ECHO_MAIN || 'YOUR_MAIN_ACCOUNT';
const HORIZON_URL = process.env.HORIZON || 'https://horizon-testnet.stellar.org';
const NETWORK = process.env.NETWORK === 'PUBLIC' ? Networks.PUBLIC : Networks.TESTNET;
const SESSION_NUM = parseInt(process.env.SESSION_NUM || process.argv[2] || '1');
const SESSION_PTS = parseInt(process.env.POINTS || '0');

async function anchorSession() {
  const server = new Horizon.Server(HORIZON_URL);
  const keypair = Keypair.fromSecret(DIAG_SECRET);
  
  const date = new Date().toISOString().slice(0, 10);
  const pts = SESSION_PTS;
  const memoText = `S${String(SESSION_NUM).padStart(3,'0')} ${pts}pts ${date}`;
  const memoFinal = memoText.length > 28 ? memoText.slice(0, 28) : memoText;
  
  console.log(`Anchoring: ${memoFinal}`);
  console.log(`From: ${DIAG_PUBLIC}`);
  console.log(`To: ${ECHO_MAIN}`);
  
  const account = await server.loadAccount(DIAG_PUBLIC);
  
  const tx = new TransactionBuilder(account, {
    fee: BASE_FEE,
    networkPassphrase: NETWORK,
  })
    .addOperation(Operation.payment({
      destination: ECHO_MAIN,
      asset: Asset.native(),
      amount: '0.0000001', // минимум
    }))
    .addMemo(Memo.text(memoFinal))
    .setTimeout(30)
    .build();
  
  tx.sign(keypair);
  
  const result = await server.submitTransaction(tx);
  const hash = result.hash;
  
  console.log(`TX Hash: ${hash}`);
  console.log(`Explorer: https://stellar.expert/explorer/${NETWORK === Networks.PUBLIC ? 'public' : 'testnet'}/tx/${hash}`);

  return { hash, memo: memoFinal, date, sessionNum: SESSION_NUM };
}

(async () => {
  try {
    const { hash, date } = await anchorSession();
    console.log('\n✅ Session anchored in Stellar blockchain');
  } catch (err) {
    console.error('ERROR:', err.message || err);
    if (err.response?.data) {
      console.error(JSON.stringify(err.response.data, null, 2));
    }
    process.exit(1);
  }
})();
