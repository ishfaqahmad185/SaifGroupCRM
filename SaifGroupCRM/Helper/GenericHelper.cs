using PhoneNumbers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace _Helper
{
    public class GenericHelper
    {

        public static string ConvertPhoneNo(string PhonoNo)
        {
            string WhatsappNo = PhonoNo;
            PhoneNumber pn = PhoneNumberUtil.GetInstance().Parse(WhatsappNo, "PK");
            string internationalPhoneNumber = PhoneNumberUtil.GetInstance().Format(pn, PhoneNumberFormat.INTERNATIONAL);
            return internationalPhoneNumber;
        }
    }
}