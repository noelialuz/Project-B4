//Licencia
//SPDX-License-Identifier: LGPL-3.0-only

//Version de solidity 
pragma solidity ^0.8.24;


//Contrato

contract Resultado {

    //-----------------------variables-----------------------
    uint256 public resultado;    
    //-----------------------Functions-----------------------

        //External functions
        
        function setResultado(uint256 num_) external {
            resultado = num_;
        }

        //Internal functions

    
}