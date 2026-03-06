package com.oceanview.dao;

import com.oceanview.model.Bill;
import java.util.List;

public interface BillDAO {
    boolean addBill(Bill bill) throws Exception;
    Bill getBillByResNo(String resNo) throws Exception;
    List<Bill> getAllBills() throws Exception;
}
