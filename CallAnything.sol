//SPDX-License-Identifier: MIT

/*
 To call a function using upcode call we need:
  1) Selector:  Function name + parameters --> convert to bytes --> hashing it --> cut hash to keep the first 8 value
  2) Encode parameters we want to add using function selector

*/

pragma solidity ^0.8.0;

contract CallAnything {
    address public s_someAddress;
    uint256 public s_amount;
    string  public signature = "transfer(address,uint256)";

    function transfer(address _someAddress, uint256 _amount) public {
        s_amount = _amount;
        s_someAddress = _someAddress;
    }
//1)
    
    // convert to bytes 
    // @param _functionName, in this params add name of function and input es: "transfer(address,uint256)"
    function createSelectorBytes(string memory _functionName) public pure returns(bytes memory){
        bytes memory encodedFunctionName = bytes(_functionName);
        return encodedFunctionName;
    }

    //hashing it
    function hashingEncodedFunctionName(bytes memory _encodedFunctionName) public pure returns(bytes32){
        bytes32 hashEncodedFunctionName = keccak256(_encodedFunctionName);
        return bytes32(hashEncodedFunctionName);
    }

    //cut hash to keep the first 8 value
    function cuttingHashEncodedFunctionName(bytes32 _hashEncodedFunctionName) public pure returns(bytes4){
        bytes4 selector = bytes4(_hashEncodedFunctionName);
        return selector;
    }

    //All three of the above steps combined into a single call
    //this is how you’ll actually use it in contracts — the three functions above are only for demonstration purposes.
    function getSelector(string memory _functionName) public pure returns(bytes4 selector){
        selector = bytes4(keccak256(bytes( _functionName)));
        return selector;
    }

//2
    //pass the result of getSelector as _selector
    function getDataToCallTransfer(bytes4 _selector, address _someAddress, uint256 _amount) public pure returns(bytes memory){
        return abi.encodeWithSelector(_selector, _someAddress, _amount);
    }

    //pass the result of getSelector as _selector
    function callFunctionUsingSelector(bytes4 _selector, address _someAddress, uint256 _amount) public returns(bool, bytes4){
        (bool success, bytes memory returnData) = address(this).call(abi.encodeWithSelector(_selector, _someAddress, _amount));
        return(success, bytes4(returnData));
    }

    //pass the signature to call the function using its name    
    function callFunctionUsingSignature(string memory _signature, address _someAddress, uint256 _amount) public returns(bool, bytes4){
        (bool success, bytes memory returnData) = address(this).call(abi.encodeWithSignature(_signature, _someAddress, _amount));
        return(success, bytes4(returnData));
    }
}