//SPDX-License-Identifier: MIT 

pragma solidity ^0.8.17;

contract Encoding{
    function combineStrings() public pure returns(string memory){
        return string(abi.encodePacked("Hi mom! ","Miss You!"));
        //return string.concat("Hi mom! ","Miss You!");
    }

    function encodeNumber(uint256 _number) public pure returns(bytes memory){
        bytes memory number = abi.encode(_number);
        return number;
    }

    function encodeNumberPacked(uint256 _number) public pure returns(bytes memory){
        bytes memory numberPacked = abi.encodePacked(_number);
        return numberPacked;
    }

    function encodeString(string memory _string) public pure returns(bytes memory){
        bytes memory stringEncoded = abi.encode(_string);
        return stringEncoded;
    }

    //gas efficient but riscky
    function encodeStringsPacked(string memory _string) public pure returns(bytes memory){
        bytes memory stringPacked = abi.encodePacked(_string);
        return stringPacked;
    }

    function returnBytesFromString(string memory _string) public pure returns(bytes memory){
        bytes memory bytesValue = bytes(_string);
        return bytesValue;
    }

    function decodeIntoString(bytes memory _bytes) public pure returns (string memory){
        string memory someString = abi.decode(_bytes, (string));
        return someString;
    }

    function decodeIntoNumber(bytes memory _bytes) public pure returns (uint256){
        uint256 someNumber = abi.decode(_bytes, (uint256));
        return someNumber;
    }

    function multiStringEncode(string memory _string1, string memory _string2) public pure returns ( bytes memory){
        bytes memory multiString = abi.encode(_string1, _string2);
        return multiString;
    }

    function multiStringDecode(bytes memory _multiString) public pure returns ( string memory, string memory){
       (string memory string1, string memory string2) =  abi.decode(_multiString, (string, string));
        return (string1, string2);
    }

     function multiStringEncodePacked(string memory _string1, string memory _string2) public pure returns ( bytes memory){
        bytes memory multiString = abi.encodePacked(_string1, _string2);
        return multiString;
    }

    //this doesn't work
    function multiStringDecodePacked(bytes memory _multiStringPacked) public pure returns ( string memory){
       string memory string1 =  abi.decode(_multiStringPacked, ( string));
        return (string1);
    }

    function multiStringCastPacked(bytes memory _multiStringPacked) public pure returns ( string memory){
       string memory string1 =  string(_multiStringPacked);
        return string1;
    }
}