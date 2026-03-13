//Licencia
//SPDX-License-Identifier: LGPL-3.0-only

//Version de solidity 
pragma solidity ^0.8.24;

//Contrato

contract sender {

    //-----------------------variables-----------------------
    address public owner;//se coloca public solo para fines educativos, el address no debería ser publico si queremos evitar problemas de seguridad
    
    constructor(){
        owner = msg.sender;//wallet de quien hace el deploy
    }

    // -------------------modifiers----------------------


    //----------------------events--------------------------

   
    //-----------------------Functions-----------------------

    //External functions

    
}