//SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

contract SimpleStorage {
    uint256 myfavouriteNumber; // not initialising makes it equal to 0
    //uint256[5] listOfFavouriteNumbers;  // declaring a static array for 5 elements

    struct Person {
        string name;
        uint256 favouriteNumber;
    }
    //dyanmic array
    Person[] public listOfPeople; // array with datatype Person

    //Person public pat = Person("Pat", 77);

    function store(uint256 _favNum) public virtual {
        myfavouriteNumber = _favNum;
    }

    function display() public view returns (uint256) {
        return myfavouriteNumber;
    }

    function addPerson(string memory _name, uint256 _favNum) public {
        listOfPeople.push(Person({name: _name, favouriteNumber: _favNum}));
        personToFavNum[_name] = _favNum;
    }

    mapping(string => uint256) public personToFavNum;
}
