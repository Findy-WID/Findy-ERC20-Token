// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract ERC20Token {
    string public name;
    string public symbol;
    uint8 public decimal;
    uint256 public totalSupply;

    mapping(address => uint) balances;
    mapping(address => mapping(address => uint)) public allowances;

    // Events
    event Transfer(address indexed _from, address indexed _to, uint256 _value);
    event Approval(address indexed _owner, address indexed _spender, uint256 _value);


    constructor(string memory _name, string memory _symbol, uint256 _totalSupply){
        name = _name;
        symbol = _symbol;
        totalSupply = _totalSupply;
        balances[msg.sender] = _totalSupply;
    }

    function balanceOf(address _owner) public view returns(uint256 balance) {
        require(_owner != address(0), "cannot make this call");
        return balances[_owner];
    }

    function transfer(address _to, uint256 _value) public returns (bool success) {
        require((balances[msg.sender] != 0) && (balances[msg.sender] >= _value), "you do not have sufficient balance to make this call") ;
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        //emit event
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(allowances[msg.sender][_from] >= _value, "There's no allowance for you");
        require(balances[_from] >= _value, "Insuffiecient Balance");

        allowances[_from][msg.sender] -= _value;
        balances[_from] -= _value;
        balances[_to] += _value;
        return true;
    }

    function approve(address _spender, uint256 _value) public returns (bool success){
        allowances[msg.sender][_spender] = _value;
        //emit event
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    function allowance(address _owner, address _spender) public view returns (uint256 remaining){
        return allowances[_owner][_spender];
    }
}