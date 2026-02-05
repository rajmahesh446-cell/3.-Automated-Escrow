contract Escrow  {
    address public buyer;
    address public seller;
    uint public amount;

    // Buyer initiates the escrow by sending funds
    constructor(address _seller) payable {
        buyer = msg.sender;
        seller = _seller;
        amount = msg.value;
    }

    // Buyer confirms receipt, releasing funds to seller
    function confirmDelivery() public {
        require(msg.sender == buyer, "Only buyer can confirm");
        payable(seller).transfer(address(this).balance);
    }

    // Simple refund logic if something goes wrong
    function refund() public {
        require(msg.sender == seller, "Only seller can refund");
        payable(buyer).transfer(address(this).balance);
    }
}
