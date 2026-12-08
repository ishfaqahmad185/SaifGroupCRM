using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class InventoryExcel
    {
        public int InventoryId { get; set; }
        public int SNo { get; set; }
        public string project { get; set; }
        public string floor { get; set; }
        public string Unit { get; set; }
        public string Size_sq_ft { get; set; }
        public string Rate { get; set; }
        public string Down_payment { get; set; }
        public string Installment { get; set; }
        public string Status { get; set; }
        public string duplicate { get; set; }
        public int UserId { get; set; }

        public InventoryExcel()
        {
            InventoryId = 0;
            SNo = 0;
            project = String.Empty;
            Unit = String.Empty;
            Size_sq_ft = String.Empty;
            Rate = String.Empty;
            Down_payment = String.Empty;
            Installment = String.Empty;
            Status = String.Empty;
            duplicate = String.Empty;
            UserId = 0;

        }
    }
}