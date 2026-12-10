import './App.css'
import {ethers} from 'ethers';
import { useState, useEffect } from 'react';

import FundForm from './components/FundForm';
import ApplyForm from './components/ApplyForm';
import ApplicantsList from './components/ApplicationList';

import contractABI from './ScholarshipFundABI.json'

const CONTRACT_ADDRESS = '...';

export default function App() {
    // 1
    const [provider, setProvider] = useState(null);
    const [contract, setContract] = useState(null);
    const [account, setAccount] = useState('');

    // 2
    const init = async () => {
        if (window.ethereum) {
          const provider = new ethers.BrowserProvider(window.ethereum);
          const singer = await provider.getSigner();

          const contract = new ethers.Contract(CONTRACT_ADDRESS, contractABI, signer);
          const accounts = await window.ethereum.request({ method: 'eth_requestAccounts '});

          setAccount(accounts[0])
          setProvider(provider);
          setContract(contract);
        } else{
          alert('Підключення до блокчейну неможливе. Встановіть MetaMask!'); 
        }
    }

    // 3
    useEffect(() => {
        init();
    }, []);

    // 4
    if (!contract) return <p> Відбувається завантаження даних...</p>

    return (
        <div className='App'>
            <h1 className='mb-3 text-primary'>
                ScholarChain
            </h1>
            <h3>
              Система "Децентралізована стипендія"
            </h3>
            <p>Ваш акаунт: {account}</p>
            <hr />
            <FundForm contract_DTO={contract} />
            <ApplyForm contract_DTO={contract}/>
            <ApplicantsList contract_DTO={contract}/>
            <hr />
        </div>
    )
}