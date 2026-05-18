# SPDX-License-Identifier: MIT
# pragma version ^0.4.3

number: public(uint256)
number_two: public(uint256)

@external
def set_number(new_number: uint256):
    self.number = new_number

@external
def increment():
    self.number += 2
    self.number_two += 2

@external 
def decrement():
    self.number -= 2
    self.number_two += 2

@external
    """
    @notice For example function selector collision
    """ 
def collate_propagate_storage(some_bytes: bytes16):
    self.number += 100

@external
def version() -> uint256:
    return 2