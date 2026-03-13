//Licencia
//SPDX-License-Identifier: LGPL-3.0-only

//Version de solidity 
pragma solidity ^0.8.24;

import "./Interfaces/IResultado.sol";
//Contrato

contract Sumador {

    //-----------------------variables-----------------------
    address resultado;//se coloca public solo para fines educativos, el address no debería ser publico si queremos evitar problemas de seguridad
     // Objeto: Interfaz + address del contract que se llama. 

    constructor(address resultado_){
        resultado = resultado_;
    }
    //-----------------------Functions-----------------------

        //External functions
        function addition(uint256 num1_, uint256 num2_) external {
           uint256 resultado_ = num1_ + num2_;
           IResultado(resultado).setResultado(resultado_);
        }
        //Internal functions

    
}