using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


    public partial class UC_Pagination : System.Web.UI.UserControl
    {
        public event EventHandler ButtonClickDemo;
        protected void Page_Load(object sender, EventArgs e)
        {

            divpager.Visible = false;
            if (Convert.ToInt32(LblTotalRecord.Text) <= 10)
            {
                divpager.Visible = true;
            }
            else
            {

                divpager.Visible = true;
            }




        }


        /// <summary>
        /// Sets the TotalRows of the label
        /// </summary>
        public int TotalRows
        {
            get { return Convert.ToInt32(LblTotal.Text); }
            set { LblTotal.Text = value.ToString(); }
        }
        public int IndexNumber
        {
            get { return Convert.ToInt32(txtIndex.Text); }
            set { txtIndex.Text = value.ToString(); }
        }
        public int TotalRecord
        {
            get { return Convert.ToInt32(LblTotalRecord.Text); }
            set { LblTotalRecord.Text = value.ToString(); }
        }

        /// <summary>
        /// PageSize get and set page size
        /// </summary>
        private int _pagesize;
        public int PageSize
        {
            get { return _pagesize; }
            set { _pagesize = value; }
        }
        /// <summary>
        /// Sets the selected value of the dropdownlist
        /// </summary>
        /// <summary>
        /// Sets the selected value of the dropdownlist
        /// </summary>
        public Int32 SelectedValue
        {
            get { return Convert.ToInt32(dllNoRows.SelectedValue); }
            set { dllNoRows.SelectedValue = value.ToString(); }
        }
        public string SelectedText
        {
            get { return dllNoRows.SelectedItem.Text; }
            set { dllNoRows.SelectedItem.Text = value.ToString(); }
        }

        public bool Enabled
        {
            get { return dllNoRows.Enabled; }
            set { dllNoRows.Enabled = value; }
        }







        protected void lblpre_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtIndex.Text != "1")
                {
                    txtIndex.Text = (Convert.ToInt32(txtIndex.Text) - 1).ToString();
                    ButtonClickDemo(sender, e);
                    dllNoRows.SelectedValue = PageSize.ToString();
                }
            }
            catch (Exception)
            {


            }
        }

        protected void lblnext_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtIndex.Text != LblTotal.Text)
                {
                    txtIndex.Text = (Convert.ToInt32(txtIndex.Text) + 1).ToString();
                    ButtonClickDemo(sender, e);
                    dllNoRows.SelectedValue = PageSize.ToString();
                }

            }
            catch (Exception)
            {


            }
        }

        protected void dllNoRows_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (Convert.ToInt32(dllNoRows.SelectedValue) <= TotalRecord)
            {
                IndexNumber = 1;
                PageSize = Convert.ToInt32(dllNoRows.SelectedValue);
                ButtonClickDemo(sender, e);
            }
            else
            {
                IndexNumber = 1;
                ButtonClickDemo(sender, e);
            }

        }

        protected void txtIndex_TextChanged(object sender, EventArgs e)
        {
            if (Convert.ToInt32(txtIndex.Text) <= Convert.ToInt32(LblTotal.Text))
            {

                ButtonClickDemo(sender, e);
            }
        }
    }
