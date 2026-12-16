<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/SiteMasterPage.Master" CodeBehind="documentEMKL_edit.aspx.vb" Inherits="WebTPM.documentEMKL_edit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script>
        $(function () {
            $("#datatable").DataTable({
                "lengthChange": false,
                "autoWidth": false
            }).buttons().container().appendTo('#datatable_wrapper .col-md-6:eq(0)');

            $('#DateReceivedDoc').datetimepicker({
                minDate: 0,
                //minDate: new Date(),
                ignoreReadonly: true,
                format: 'DD MMM yyyy'
            });
            $('#DateOutCompleted').datetimepicker({
                minDate: 0,
                //minDate: new Date(),
                ignoreReadonly: true,
                format: 'DD MMM yyyy'
            });
            $('#DateReportDO').datetimepicker({
                minDate: 0,
                //minDate: new Date(),
                ignoreReadonly: true,
                format: 'DD MMM yyyy'
            });
        })

        function calcIDRSummary1() {
            var txtHPIRP1 = '<%= txtHPIRP1.ClientID %>';
            var txtInvoiceRP1 = '<%= txtInvoiceRP1.ClientID %>';
            var lblIncomeRP1 = '<%= lblIncomeRP1.ClientID %>';

            var valHPIRP1 = document.getElementById(txtHPIRP1).value;
            var valInvoiceRP1 = document.getElementById(txtInvoiceRP1).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP1 = parseFloat(valHPIRP1.replace(",", "")) || 0;
            var numberInvoiceRP1 = parseFloat(valInvoiceRP1.replace(",", "")) || 0;

            var total = numberInvoiceRP1 - numberHPIRP1
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP1).textContent = result;

            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcIDRSummary2() {
            var txtHPIRP2 = '<%= txtHPIRP2.ClientID %>';
            var txtInvoiceRP2 = '<%= txtInvoiceRP2.ClientID %>';
            var lblIncomeRP2 = '<%= lblIncomeRP2.ClientID %>';

            var valHPIRP2 = document.getElementById(txtHPIRP2).value;
            var valInvoiceRP2 = document.getElementById(txtInvoiceRP2).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP2 = parseFloat(valHPIRP2.replace(",", "")) || 0;
            var numberInvoiceRP2 = parseFloat(valInvoiceRP2.replace(",", "")) || 0;

            var total = numberInvoiceRP2 - numberHPIRP2
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP2).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcIDRSummary3() {
            var txtHPIRP3 = '<%= txtHPIRP3.ClientID %>';
            var txtInvoiceRP3 = '<%= txtInvoiceRP3.ClientID %>';
            var lblIncomeRP3 = '<%= lblIncomeRP3.ClientID %>';

            var valHPIRP3 = document.getElementById(txtHPIRP3).value;
            var valInvoiceRP3 = document.getElementById(txtInvoiceRP3).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP3 = parseFloat(valHPIRP3.replace(",", "")) || 0;
            var numberInvoiceRP3 = parseFloat(valInvoiceRP3.replace(",", "")) || 0;

            var total = numberInvoiceRP3 - numberHPIRP3
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP3).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
        }

        function calcIDRSummary4() {
            var txtHPIRP4 = '<%= txtHPIRP4.ClientID %>';
            var txtInvoiceRP4 = '<%= txtInvoiceRP4.ClientID %>';
            var lblIncomeRP4 = '<%= lblIncomeRP4.ClientID %>';

            var valHPIRP4 = document.getElementById(txtHPIRP4).value;
            var valInvoiceRP4 = document.getElementById(txtInvoiceRP4).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP4 = parseFloat(valHPIRP4.replace(",", "")) || 0;
            var numberInvoiceRP4 = parseFloat(valInvoiceRP4.replace(",", "")) || 0;

            var total = numberInvoiceRP4 - numberHPIRP4
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP4).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcIDRSummary5() {
            var txtHPIRP5 = '<%= txtHPIRP5.ClientID %>';
            var txtInvoiceRP5 = '<%= txtInvoiceRP5.ClientID %>';
            var lblIncomeRP5 = '<%= lblIncomeRP5.ClientID %>';

            var valHPIRP5 = document.getElementById(txtHPIRP5).value;
            var valInvoiceRP5 = document.getElementById(txtInvoiceRP5).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP5 = parseFloat(valHPIRP5.replace(",", "")) || 0;
            var numberInvoiceRP5 = parseFloat(valInvoiceRP5.replace(",", "")) || 0;

            var total = numberInvoiceRP5 - numberHPIRP5
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP5).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcIDRSummary6() {
            var txtHPIRP6 = '<%= txtHPIRP6.ClientID %>';
            var txtInvoiceRP6 = '<%= txtInvoiceRP6.ClientID %>';
            var lblIncomeRP6 = '<%= lblIncomeRP6.ClientID %>';

            var valHPIRP6 = document.getElementById(txtHPIRP6).value;
            var valInvoiceRP6 = document.getElementById(txtInvoiceRP6).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP6 = parseFloat(valHPIRP6.replace(",", "")) || 0;
            var numberInvoiceRP6 = parseFloat(valInvoiceRP6.replace(",", "")) || 0;

            var total = numberInvoiceRP6 - numberHPIRP6
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP6).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcIDRSummary7() {
            var txtHPIRP7 = '<%= txtHPIRP7.ClientID %>';
            var txtInvoiceRP7 = '<%= txtInvoiceRP7.ClientID %>';
            var lblIncomeRP7 = '<%= lblIncomeRP7.ClientID %>';

            var valHPIRP7 = document.getElementById(txtHPIRP7).value;
            var valInvoiceRP7 = document.getElementById(txtInvoiceRP7).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP7 = parseFloat(valHPIRP7.replace(",", "")) || 0;
            var numberInvoiceRP7 = parseFloat(valInvoiceRP7.replace(",", "")) || 0;

            var total = numberInvoiceRP7 - numberHPIRP7
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP7).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary8() {
            var txtHPIRP8 = '<%= txtHPIRP8.ClientID %>';
            var txtInvoiceRP8 = '<%= txtInvoiceRP8.ClientID %>';
            var lblIncomeRP8 = '<%= lblIncomeRP8.ClientID %>';

            var valHPIRP8 = document.getElementById(txtHPIRP8).value;
            var valInvoiceRP8 = document.getElementById(txtInvoiceRP8).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP8 = parseFloat(valHPIRP8.replace(",", "")) || 0;
            var numberInvoiceRP8 = parseFloat(valInvoiceRP8.replace(",", "")) || 0;

            var total = numberInvoiceRP8 - numberHPIRP8
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP8).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary9() {
            var txtHPIRP9 = '<%= txtHPIRP9.ClientID %>';
            var txtInvoiceRP9 = '<%= txtInvoiceRP9.ClientID %>';
            var lblIncomeRP9 = '<%= lblIncomeRP9.ClientID %>';

            var valHPIRP9 = document.getElementById(txtHPIRP9).value;
            var valInvoiceRP9 = document.getElementById(txtInvoiceRP9).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP9 = parseFloat(valHPIRP9.replace(",", "")) || 0;
            var numberInvoiceRP9 = parseFloat(valInvoiceRP9.replace(",", "")) || 0;

            var total = numberInvoiceRP9 - numberHPIRP9
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP9).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary10() {
            var txtHPIRP10 = '<%= txtHPIRP10.ClientID %>';
            var txtInvoiceRP10 = '<%= txtInvoiceRP10.ClientID %>';
            var lblIncomeRP10 = '<%= lblIncomeRP10.ClientID %>';

            var valHPIRP10 = document.getElementById(txtHPIRP10).value;
            var valInvoiceRP10 = document.getElementById(txtInvoiceRP10).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP10 = parseFloat(valHPIRP10.replace(",", "")) || 0;
            var numberInvoiceRP10 = parseFloat(valInvoiceRP10.replace(",", "")) || 0;

            var total = numberInvoiceRP10 - numberHPIRP10
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP10).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary11() {
            var txtHPIRP11 = '<%= txtHPIRP11.ClientID %>';
            var txtInvoiceRP11 = '<%= txtInvoiceRP11.ClientID %>';
            var lblIncomeRP11 = '<%= lblIncomeRP11.ClientID %>';

            var valHPIRP11 = document.getElementById(txtHPIRP11).value;
            var valInvoiceRP11 = document.getElementById(txtInvoiceRP11).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP11 = parseFloat(valHPIRP11.replace(",", "")) || 0;
            var numberInvoiceRP11 = parseFloat(valInvoiceRP11.replace(",", "")) || 0;

            var total = numberInvoiceRP11 - numberHPIRP11
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP11).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary12() {
            var txtHPIRP12 = '<%= txtHPIRP12.ClientID %>';
            var txtInvoiceRP12 = '<%= txtInvoiceRP12.ClientID %>';
            var lblIncomeRP12 = '<%= lblIncomeRP12.ClientID %>';

            var valHPIRP12 = document.getElementById(txtHPIRP12).value;
            var valInvoiceRP12 = document.getElementById(txtInvoiceRP12).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP12 = parseFloat(valHPIRP12.replace(",", "")) || 0;
            var numberInvoiceRP12 = parseFloat(valInvoiceRP12.replace(",", "")) || 0;

            var total = numberInvoiceRP12 - numberHPIRP12
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP12).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary13() {
            var txtHPIRP13 = '<%= txtHPIRP13.ClientID %>';
            var txtInvoiceRP13 = '<%= txtInvoiceRP13.ClientID %>';
            var lblIncomeRP13 = '<%= lblIncomeRP13.ClientID %>';

            var valHPIRP13 = document.getElementById(txtHPIRP13).value;
            var valInvoiceRP13 = document.getElementById(txtInvoiceRP13).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP13 = parseFloat(valHPIRP13.replace(",", "")) || 0;
            var numberInvoiceRP13 = parseFloat(valInvoiceRP13.replace(",", "")) || 0;

            var total = numberInvoiceRP13 - numberHPIRP13
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP13).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary14() {
            var txtHPIRP14 = '<%= txtHPIRP14.ClientID %>';
            var txtInvoiceRP14 = '<%= txtInvoiceRP14.ClientID %>';
            var lblIncomeRP14 = '<%= lblIncomeRP14.ClientID %>';

            var valHPIRP14 = document.getElementById(txtHPIRP14).value;
            var valInvoiceRP14 = document.getElementById(txtInvoiceRP14).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP14 = parseFloat(valHPIRP14.replace(",", "")) || 0;
            var numberInvoiceRP14 = parseFloat(valInvoiceRP14.replace(",", "")) || 0;

            var total = numberInvoiceRP14 - numberHPIRP14
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP14).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary15() {
            var txtHPIRP15 = '<%= txtHPIRP15.ClientID %>';
            var txtInvoiceRP15 = '<%= txtInvoiceRP15.ClientID %>';
            var lblIncomeRP15 = '<%= lblIncomeRP15.ClientID %>';

            var valHPIRP15 = document.getElementById(txtHPIRP15).value;
            var valInvoiceRP15 = document.getElementById(txtInvoiceRP15).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP15 = parseFloat(valHPIRP15.replace(",", "")) || 0;
            var numberInvoiceRP15 = parseFloat(valInvoiceRP15.replace(",", "")) || 0;

            var total = numberInvoiceRP15 - numberHPIRP15
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP15).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary16() {
            var txtHPIRP16 = '<%= txtHPIRP16.ClientID %>';
            var txtInvoiceRP16 = '<%= txtInvoiceRP16.ClientID %>';
            var lblIncomeRP16 = '<%= lblIncomeRP16.ClientID %>';

            var valHPIRP16 = document.getElementById(txtHPIRP16).value;
            var valInvoiceRP16 = document.getElementById(txtInvoiceRP16).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP16 = parseFloat(valHPIRP16.replace(",", "")) || 0;
            var numberInvoiceRP16 = parseFloat(valInvoiceRP16.replace(",", "")) || 0;

            var total = numberInvoiceRP16 - numberHPIRP16
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP16).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary17() {
            var txtHPIRP17 = '<%= txtHPIRP17.ClientID %>';
            var txtInvoiceRP17 = '<%= txtInvoiceRP17.ClientID %>';
            var lblIncomeRP17 = '<%= lblIncomeRP17.ClientID %>';

            var valHPIRP17 = document.getElementById(txtHPIRP17).value;
            var valInvoiceRP17 = document.getElementById(txtInvoiceRP17).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP17 = parseFloat(valHPIRP17.replace(",", "")) || 0;
            var numberInvoiceRP17 = parseFloat(valInvoiceRP17.replace(",", "")) || 0;

            var total = numberInvoiceRP17 - numberHPIRP17
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP17).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary18() {
            var txtHPIRP18 = '<%= txtHPIRP18.ClientID %>';
            var txtInvoiceRP18 = '<%= txtInvoiceRP18.ClientID %>';
            var lblIncomeRP18 = '<%= lblIncomeRP18.ClientID %>';

            var valHPIRP18 = document.getElementById(txtHPIRP18).value;
            var valInvoiceRP18 = document.getElementById(txtInvoiceRP18).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP18 = parseFloat(valHPIRP18.replace(",", "")) || 0;
            var numberInvoiceRP18 = parseFloat(valInvoiceRP18.replace(",", "")) || 0;

            var total = numberInvoiceRP18 - numberHPIRP18
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP18).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary19() {
            var txtHPIRP19 = '<%= txtHPIRP19.ClientID %>';
            var txtInvoiceRP19 = '<%= txtInvoiceRP19.ClientID %>';
            var lblIncomeRP19 = '<%= lblIncomeRP19.ClientID %>';

            var valHPIRP19 = document.getElementById(txtHPIRP19).value;
            var valInvoiceRP19 = document.getElementById(txtInvoiceRP19).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP19 = parseFloat(valHPIRP19.replace(",", "")) || 0;
            var numberInvoiceRP19 = parseFloat(valInvoiceRP19.replace(",", "")) || 0;

            var total = numberInvoiceRP19 - numberHPIRP19
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP19).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary20() {
            var txtHPIRP20 = '<%= txtHPIRP20.ClientID %>';
            var txtInvoiceRP20 = '<%= txtInvoiceRP20.ClientID %>';
            var lblIncomeRP20 = '<%= lblIncomeRP20.ClientID %>';

            var valHPIRP20 = document.getElementById(txtHPIRP20).value;
            var valInvoiceRP20 = document.getElementById(txtInvoiceRP20).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP20 = parseFloat(valHPIRP20.replace(",", "")) || 0;
            var numberInvoiceRP20 = parseFloat(valInvoiceRP20.replace(",", "")) || 0;

            var total = numberInvoiceRP20 - numberHPIRP20
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP20).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary21() {
            var txtHPIRP21 = '<%= txtHPIRP21.ClientID %>';
            var txtInvoiceRP21 = '<%= txtInvoiceRP21.ClientID %>';
            var lblIncomeRP21 = '<%= lblIncomeRP21.ClientID %>';

            var valHPIRP21 = document.getElementById(txtHPIRP21).value;
            var valInvoiceRP21 = document.getElementById(txtInvoiceRP21).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP21 = parseFloat(valHPIRP21.replace(",", "")) || 0;
            var numberInvoiceRP21 = parseFloat(valInvoiceRP21.replace(",", "")) || 0;

            var total = numberInvoiceRP21 - numberHPIRP21
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP21).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary22() {
            var txtHPIRP22 = '<%= txtHPIRP22.ClientID %>';
            var txtInvoiceRP22 = '<%= txtInvoiceRP22.ClientID %>';
            var lblIncomeRP22 = '<%= lblIncomeRP22.ClientID %>';

            var valHPIRP22 = document.getElementById(txtHPIRP22).value;
            var valInvoiceRP22 = document.getElementById(txtInvoiceRP22).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP22 = parseFloat(valHPIRP22.replace(",", "")) || 0;
            var numberInvoiceRP22 = parseFloat(valInvoiceRP22.replace(",", "")) || 0;

            var total = numberInvoiceRP22 - numberHPIRP22
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP22).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary23() {
            var txtHPIRP23 = '<%= txtHPIRP23.ClientID %>';
            var txtInvoiceRP23 = '<%= txtInvoiceRP23.ClientID %>';
            var lblIncomeRP23 = '<%= lblIncomeRP23.ClientID %>';

            var valHPIRP23 = document.getElementById(txtHPIRP23).value;
            var valInvoiceRP23 = document.getElementById(txtInvoiceRP23).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP23 = parseFloat(valHPIRP23.replace(",", "")) || 0;
            var numberInvoiceRP23 = parseFloat(valInvoiceRP23.replace(",", "")) || 0;

            var total = numberInvoiceRP23 - numberHPIRP23
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP23).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary24() {
            var txtHPIRP24 = '<%= txtHPIRP24.ClientID %>';
            var txtInvoiceRP24 = '<%= txtInvoiceRP24.ClientID %>';
            var lblIncomeRP24 = '<%= lblIncomeRP24.ClientID %>';

            var valHPIRP24 = document.getElementById(txtHPIRP24).value;
            var valInvoiceRP24 = document.getElementById(txtInvoiceRP24).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP24 = parseFloat(valHPIRP24.replace(",", "")) || 0;
            var numberInvoiceRP24 = parseFloat(valInvoiceRP24.replace(",", "")) || 0;

            var total = numberInvoiceRP24 - numberHPIRP24
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP24).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary25() {
            var txtHPIRP25 = '<%= txtHPIRP25.ClientID %>';
            var txtInvoiceRP25 = '<%= txtInvoiceRP25.ClientID %>';
            var lblIncomeRP25 = '<%= lblIncomeRP25.ClientID %>';

            var valHPIRP25 = document.getElementById(txtHPIRP25).value;
            var valInvoiceRP25 = document.getElementById(txtInvoiceRP25).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP25 = parseFloat(valHPIRP25.replace(",", "")) || 0;
            var numberInvoiceRP25 = parseFloat(valInvoiceRP25.replace(",", "")) || 0;

            var total = numberInvoiceRP25 - numberHPIRP25
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP25).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary26() {
            var txtHPIRP26 = '<%= txtHPIRP26.ClientID %>';
            var txtInvoiceRP26 = '<%= txtInvoiceRP26.ClientID %>';
            var lblIncomeRP26 = '<%= lblIncomeRP26.ClientID %>';

            var valHPIRP26 = document.getElementById(txtHPIRP26).value;
            var valInvoiceRP26 = document.getElementById(txtInvoiceRP26).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP26 = parseFloat(valHPIRP26.replace(",", "")) || 0;
            var numberInvoiceRP26 = parseFloat(valInvoiceRP26.replace(",", "")) || 0;

            var total = numberInvoiceRP26 - numberHPIRP26
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP26).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary27() {
            var txtHPIRP27 = '<%= txtHPIRP27.ClientID %>';
            var txtInvoiceRP27 = '<%= txtInvoiceRP27.ClientID %>';
            var lblIncomeRP27 = '<%= lblIncomeRP27.ClientID %>';

            var valHPIRP27 = document.getElementById(txtHPIRP27).value;
            var valInvoiceRP27 = document.getElementById(txtInvoiceRP27).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP27 = parseFloat(valHPIRP27.replace(",", "")) || 0;
            var numberInvoiceRP27 = parseFloat(valInvoiceRP27.replace(",", "")) || 0;

            var total = numberInvoiceRP27 - numberHPIRP27
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP27).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary28() {
            var txtHPIRP28 = '<%= txtHPIRP28.ClientID %>';
            var txtInvoiceRP28 = '<%= txtInvoiceRP28.ClientID %>';
            var lblIncomeRP28 = '<%= lblIncomeRP28.ClientID %>';

            var valHPIRP28 = document.getElementById(txtHPIRP28).value;
            var valInvoiceRP28 = document.getElementById(txtInvoiceRP28).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP28 = parseFloat(valHPIRP28.replace(",", "")) || 0;
            var numberInvoiceRP28 = parseFloat(valInvoiceRP28.replace(",", "")) || 0;

            var total = numberInvoiceRP28 - numberHPIRP28
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP28).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary29() {
            var txtHPIRP29 = '<%= txtHPIRP29.ClientID %>';
            var txtInvoiceRP29 = '<%= txtInvoiceRP29.ClientID %>';
            var lblIncomeRP29 = '<%= lblIncomeRP29.ClientID %>';

            var valHPIRP29 = document.getElementById(txtHPIRP29).value;
            var valInvoiceRP29 = document.getElementById(txtInvoiceRP29).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP29 = parseFloat(valHPIRP29.replace(",", "")) || 0;
            var numberInvoiceRP29 = parseFloat(valInvoiceRP29.replace(",", "")) || 0;

            var total = numberInvoiceRP29 - numberHPIRP29
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP29).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary30() {
            var txtHPIRP30 = '<%= txtHPIRP30.ClientID %>';
            var txtInvoiceRP30 = '<%= txtInvoiceRP30.ClientID %>';
            var lblIncomeRP30 = '<%= lblIncomeRP30.ClientID %>';

            var valHPIRP30 = document.getElementById(txtHPIRP30).value;
            var valInvoiceRP30 = document.getElementById(txtInvoiceRP30).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP30 = parseFloat(valHPIRP30.replace(",", "")) || 0;
            var numberInvoiceRP30 = parseFloat(valInvoiceRP30.replace(",", "")) || 0;

            var total = numberInvoiceRP30 - numberHPIRP30
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP30).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary31() {
            var txtHPIRP31 = '<%= txtHPIRP31.ClientID %>';
            var txtInvoiceRP31 = '<%= txtInvoiceRP31.ClientID %>';
            var lblIncomeRP31 = '<%= lblIncomeRP31.ClientID %>';

            var valHPIRP31 = document.getElementById(txtHPIRP31).value;
            var valInvoiceRP31 = document.getElementById(txtInvoiceRP31).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP31 = parseFloat(valHPIRP31.replace(",", "")) || 0;
            var numberInvoiceRP31 = parseFloat(valInvoiceRP31.replace(",", "")) || 0;

            var total = numberInvoiceRP31 - numberHPIRP31
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP31).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary32() {
            var txtHPIRP32 = '<%= txtHPIRP32.ClientID %>';
            var txtInvoiceRP32 = '<%= txtInvoiceRP32.ClientID %>';
            var lblIncomeRP32 = '<%= lblIncomeRP32.ClientID %>';

            var valHPIRP32 = document.getElementById(txtHPIRP32).value;
            var valInvoiceRP32 = document.getElementById(txtInvoiceRP32).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP32 = parseFloat(valHPIRP32.replace(",", "")) || 0;
            var numberInvoiceRP32 = parseFloat(valInvoiceRP32.replace(",", "")) || 0;

            var total = numberInvoiceRP32 - numberHPIRP32
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP32).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary33() {
            var txtHPIRP33 = '<%= txtHPIRP33.ClientID %>';
            var txtInvoiceRP33 = '<%= txtInvoiceRP33.ClientID %>';
            var lblIncomeRP33 = '<%= lblIncomeRP33.ClientID %>';

            var valHPIRP33 = document.getElementById(txtHPIRP33).value;
            var valInvoiceRP33 = document.getElementById(txtInvoiceRP33).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP33 = parseFloat(valHPIRP33.replace(",", "")) || 0;
            var numberInvoiceRP33 = parseFloat(valInvoiceRP33.replace(",", "")) || 0;

            var total = numberInvoiceRP33 - numberHPIRP33
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP33).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }
        function calcIDRSummary34() {
            var txtHPIRP34 = '<%= txtHPIRP34.ClientID %>';
            var txtInvoiceRP34 = '<%= txtInvoiceRP34.ClientID %>';
            var lblIncomeRP34 = '<%= lblIncomeRP34.ClientID %>';

            var valHPIRP34 = document.getElementById(txtHPIRP34).value;
            var valInvoiceRP34 = document.getElementById(txtInvoiceRP34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP34 = parseFloat(valHPIRP34.replace(",", "")) || 0;
            var numberInvoiceRP34 = parseFloat(valInvoiceRP34.replace(",", "")) || 0;

            var total = numberInvoiceRP34 - numberHPIRP34
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeRP34).textContent = result;
            caclTotalHPIIDRSummary();
            caclTotalInvoiceIDRSummary();
            caclTotalIncomeIDRSummary();
        }

        function calcUSDSummary1() {
            var txtHPIUSD1 = '<%= txtHPIUSD1.ClientID %>';
            var txtInvoiceUSD1 = '<%= txtInvoiceUSD1.ClientID %>';
            var lblIncomeUSD1 = '<%= lblIncomeUSD1.ClientID %>';

            var valHPIUSD1 = document.getElementById(txtHPIUSD1).value;
            var valInvoiceUSD1 = document.getElementById(txtInvoiceUSD1).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD1 = parseFloat(valHPIUSD1.replace(",", "")) || 0;
            var numberInvoiceUSD1 = parseFloat(valInvoiceUSD1.replace(",", "")) || 0;

            var total = numberInvoiceUSD1 - numberHPIUSD1
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD1).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary2() {
            var txtHPIUSD2 = '<%= txtHPIUSD2.ClientID %>';
            var txtInvoiceUSD2 = '<%= txtInvoiceUSD2.ClientID %>';
            var lblIncomeUSD2 = '<%= lblIncomeUSD2.ClientID %>';

            var valHPIUSD2 = document.getElementById(txtHPIUSD2).value;
            var valInvoiceUSD2 = document.getElementById(txtInvoiceUSD2).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD2 = parseFloat(valHPIUSD2.replace(",", "")) || 0;
            var numberInvoiceUSD2 = parseFloat(valInvoiceUSD2.replace(",", "")) || 0;

            var total = numberInvoiceUSD2 - numberHPIUSD2
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD2).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary3() {
            var txtHPIUSD3 = '<%= txtHPIUSD3.ClientID %>';
            var txtInvoiceUSD3 = '<%= txtInvoiceUSD3.ClientID %>';
            var lblIncomeUSD3 = '<%= lblIncomeUSD3.ClientID %>';

            var valHPIUSD3 = document.getElementById(txtHPIUSD3).value;
            var valInvoiceUSD3 = document.getElementById(txtInvoiceUSD3).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD3 = parseFloat(valHPIUSD3.replace(",", "")) || 0;
            var numberInvoiceUSD3 = parseFloat(valInvoiceUSD3.replace(",", "")) || 0;

            var total = numberInvoiceUSD3 - numberHPIUSD3
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD3).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary4() {
            var txtHPIUSD4 = '<%= txtHPIUSD4.ClientID %>';
            var txtInvoiceUSD4 = '<%= txtInvoiceUSD4.ClientID %>';
            var lblIncomeUSD4 = '<%= lblIncomeUSD4.ClientID %>';

            var valHPIUSD4 = document.getElementById(txtHPIUSD4).value;
            var valInvoiceUSD4 = document.getElementById(txtInvoiceUSD4).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD4 = parseFloat(valHPIUSD4.replace(",", "")) || 0;
            var numberInvoiceUSD4 = parseFloat(valInvoiceUSD4.replace(",", "")) || 0;

            var total = numberInvoiceUSD4 - numberHPIUSD4
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD4).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary5() {
            var txtHPIUSD5 = '<%= txtHPIUSD5.ClientID %>';
            var txtInvoiceUSD5 = '<%= txtInvoiceUSD5.ClientID %>';
            var lblIncomeUSD5 = '<%= lblIncomeUSD5.ClientID %>';

            var valHPIUSD5 = document.getElementById(txtHPIUSD5).value;
            var valInvoiceUSD5 = document.getElementById(txtInvoiceUSD5).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD5 = parseFloat(valHPIUSD5.replace(",", "")) || 0;
            var numberInvoiceUSD5 = parseFloat(valInvoiceUSD5.replace(",", "")) || 0;

            var total = numberInvoiceUSD5 - numberHPIUSD5
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD5).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary6() {
            var txtHPIUSD6 = '<%= txtHPIUSD6.ClientID %>';
            var txtInvoiceUSD6 = '<%= txtInvoiceUSD6.ClientID %>';
            var lblIncomeUSD6 = '<%= lblIncomeUSD6.ClientID %>';

            var valHPIUSD6 = document.getElementById(txtHPIUSD6).value;
            var valInvoiceUSD6 = document.getElementById(txtInvoiceUSD6).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD6 = parseFloat(valHPIUSD6.replace(",", "")) || 0;
            var numberInvoiceUSD6 = parseFloat(valInvoiceUSD6.replace(",", "")) || 0;

            var total = numberInvoiceUSD6 - numberHPIUSD6
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD6).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary7() {
            var txtHPIUSD7 = '<%= txtHPIUSD7.ClientID %>';
            var txtInvoiceUSD7 = '<%= txtInvoiceUSD7.ClientID %>';
            var lblIncomeUSD7 = '<%= lblIncomeUSD7.ClientID %>';

            var valHPIUSD7 = document.getElementById(txtHPIUSD7).value;
            var valInvoiceUSD7 = document.getElementById(txtInvoiceUSD7).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD7 = parseFloat(valHPIUSD7.replace(",", "")) || 0;
            var numberInvoiceUSD7 = parseFloat(valInvoiceUSD7.replace(",", "")) || 0;

            var total = numberInvoiceUSD7 - numberHPIUSD7
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD7).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary8() {
            var txtHPIUSD8 = '<%= txtHPIUSD8.ClientID %>';
            var txtInvoiceUSD8 = '<%= txtInvoiceUSD8.ClientID %>';
            var lblIncomeUSD8 = '<%= lblIncomeUSD8.ClientID %>';

            var valHPIUSD8 = document.getElementById(txtHPIUSD8).value;
            var valInvoiceUSD8 = document.getElementById(txtInvoiceUSD8).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD8 = parseFloat(valHPIUSD8.replace(",", "")) || 0;
            var numberInvoiceUSD8 = parseFloat(valInvoiceUSD8.replace(",", "")) || 0;

            var total = numberInvoiceUSD8 - numberHPIUSD8
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD8).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary9() {
            var txtHPIUSD9 = '<%= txtHPIUSD9.ClientID %>';
            var txtInvoiceUSD9 = '<%= txtInvoiceUSD9.ClientID %>';
            var lblIncomeUSD9 = '<%= lblIncomeUSD9.ClientID %>';

            var valHPIUSD9 = document.getElementById(txtHPIUSD9).value;
            var valInvoiceUSD9 = document.getElementById(txtInvoiceUSD9).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD9 = parseFloat(valHPIUSD9.replace(",", "")) || 0;
            var numberInvoiceUSD9 = parseFloat(valInvoiceUSD9.replace(",", "")) || 0;

            var total = numberInvoiceUSD9 - numberHPIUSD9
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD9).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary10() {
            var txtHPIUSD10 = '<%= txtHPIUSD10.ClientID %>';
            var txtInvoiceUSD10 = '<%= txtInvoiceUSD10.ClientID %>';
            var lblIncomeUSD10 = '<%= lblIncomeUSD10.ClientID %>';

            var valHPIUSD10 = document.getElementById(txtHPIUSD10).value;
            var valInvoiceUSD10 = document.getElementById(txtInvoiceUSD10).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD10 = parseFloat(valHPIUSD10.replace(",", "")) || 0;
            var numberInvoiceUSD10 = parseFloat(valInvoiceUSD10.replace(",", "")) || 0;

            var total = numberInvoiceUSD10 - numberHPIUSD10
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD10).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary11() {
            var txtHPIUSD11 = '<%= txtHPIUSD11.ClientID %>';
            var txtInvoiceUSD11 = '<%= txtInvoiceUSD11.ClientID %>';
            var lblIncomeUSD11 = '<%= lblIncomeUSD11.ClientID %>';

            var valHPIUSD11 = document.getElementById(txtHPIUSD11).value;
            var valInvoiceUSD11 = document.getElementById(txtInvoiceUSD11).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD11 = parseFloat(valHPIUSD11.replace(",", "")) || 0;
            var numberInvoiceUSD11 = parseFloat(valInvoiceUSD11.replace(",", "")) || 0;

            var total = numberInvoiceUSD11 - numberHPIUSD11
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD11).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary12() {
            var txtHPIUSD12 = '<%= txtHPIUSD12.ClientID %>';
            var txtInvoiceUSD12 = '<%= txtInvoiceUSD12.ClientID %>';
            var lblIncomeUSD12 = '<%= lblIncomeUSD12.ClientID %>';

            var valHPIUSD12 = document.getElementById(txtHPIUSD12).value;
            var valInvoiceUSD12 = document.getElementById(txtInvoiceUSD12).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD12 = parseFloat(valHPIUSD12.replace(",", "")) || 0;
            var numberInvoiceUSD12 = parseFloat(valInvoiceUSD12.replace(",", "")) || 0;

            var total = numberInvoiceUSD12 - numberHPIUSD12
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD12).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary13() {
            var txtHPIUSD13 = '<%= txtHPIUSD13.ClientID %>';
            var txtInvoiceUSD13 = '<%= txtInvoiceUSD13.ClientID %>';
            var lblIncomeUSD13 = '<%= lblIncomeUSD13.ClientID %>';

            var valHPIUSD13 = document.getElementById(txtHPIUSD13).value;
            var valInvoiceUSD13 = document.getElementById(txtInvoiceUSD13).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD13 = parseFloat(valHPIUSD13.replace(",", "")) || 0;
            var numberInvoiceUSD13 = parseFloat(valInvoiceUSD13.replace(",", "")) || 0;

            var total = numberInvoiceUSD13 - numberHPIUSD13
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD13).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary14() {
            var txtHPIUSD14 = '<%= txtHPIUSD14.ClientID %>';
            var txtInvoiceUSD14 = '<%= txtInvoiceUSD14.ClientID %>';
            var lblIncomeUSD14 = '<%= lblIncomeUSD14.ClientID %>';

            var valHPIUSD14 = document.getElementById(txtHPIUSD14).value;
            var valInvoiceUSD14 = document.getElementById(txtInvoiceUSD14).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD14 = parseFloat(valHPIUSD14.replace(",", "")) || 0;
            var numberInvoiceUSD14 = parseFloat(valInvoiceUSD14.replace(",", "")) || 0;

            var total = numberInvoiceUSD14 - numberHPIUSD14
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD14).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary15() {
            var txtHPIUSD15 = '<%= txtHPIUSD15.ClientID %>';
            var txtInvoiceUSD15 = '<%= txtInvoiceUSD15.ClientID %>';
            var lblIncomeUSD15 = '<%= lblIncomeUSD15.ClientID %>';

            var valHPIUSD15 = document.getElementById(txtHPIUSD15).value;
            var valInvoiceUSD15 = document.getElementById(txtInvoiceUSD15).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD15 = parseFloat(valHPIUSD15.replace(",", "")) || 0;
            var numberInvoiceUSD15 = parseFloat(valInvoiceUSD15.replace(",", "")) || 0;

            var total = numberInvoiceUSD15 - numberHPIUSD15
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD15).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary16() {
            var txtHPIUSD16 = '<%= txtHPIUSD16.ClientID %>';
            var txtInvoiceUSD16 = '<%= txtInvoiceUSD16.ClientID %>';
            var lblIncomeUSD16 = '<%= lblIncomeUSD16.ClientID %>';

            var valHPIUSD16 = document.getElementById(txtHPIUSD16).value;
            var valInvoiceUSD16 = document.getElementById(txtInvoiceUSD16).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD16 = parseFloat(valHPIUSD16.replace(",", "")) || 0;
            var numberInvoiceUSD16 = parseFloat(valInvoiceUSD16.replace(",", "")) || 0;

            var total = numberInvoiceUSD16 - numberHPIUSD16
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD16).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary17() {
            var txtHPIUSD17 = '<%= txtHPIUSD17.ClientID %>';
            var txtInvoiceUSD17 = '<%= txtInvoiceUSD17.ClientID %>';
            var lblIncomeUSD17 = '<%= lblIncomeUSD17.ClientID %>';

            var valHPIUSD17 = document.getElementById(txtHPIUSD17).value;
            var valInvoiceUSD17 = document.getElementById(txtInvoiceUSD17).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD17 = parseFloat(valHPIUSD17.replace(",", "")) || 0;
            var numberInvoiceUSD17 = parseFloat(valInvoiceUSD17.replace(",", "")) || 0;

            var total = numberInvoiceUSD17 - numberHPIUSD17
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD17).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary18() {
            var txtHPIUSD18 = '<%= txtHPIUSD18.ClientID %>';
            var txtInvoiceUSD18 = '<%= txtInvoiceUSD18.ClientID %>';
            var lblIncomeUSD18 = '<%= lblIncomeUSD18.ClientID %>';

            var valHPIUSD18 = document.getElementById(txtHPIUSD18).value;
            var valInvoiceUSD18 = document.getElementById(txtInvoiceUSD18).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD18 = parseFloat(valHPIUSD18.replace(",", "")) || 0;
            var numberInvoiceUSD18 = parseFloat(valInvoiceUSD18.replace(",", "")) || 0;

            var total = numberInvoiceUSD18 - numberHPIUSD18
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD18).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary19() {
            var txtHPIUSD19 = '<%= txtHPIUSD19.ClientID %>';
            var txtInvoiceUSD19 = '<%= txtInvoiceUSD19.ClientID %>';
            var lblIncomeUSD19 = '<%= lblIncomeUSD19.ClientID %>';

            var valHPIUSD19 = document.getElementById(txtHPIUSD19).value;
            var valInvoiceUSD19 = document.getElementById(txtInvoiceUSD19).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD19 = parseFloat(valHPIUSD19.replace(",", "")) || 0;
            var numberInvoiceUSD19 = parseFloat(valInvoiceUSD19.replace(",", "")) || 0;

            var total = numberInvoiceUSD19 - numberHPIUSD19
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD19).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary20() {
            var txtHPIUSD20 = '<%= txtHPIUSD20.ClientID %>';
            var txtInvoiceUSD20 = '<%= txtInvoiceUSD20.ClientID %>';
            var lblIncomeUSD20 = '<%= lblIncomeUSD20.ClientID %>';

            var valHPIUSD20 = document.getElementById(txtHPIUSD20).value;
            var valInvoiceUSD20 = document.getElementById(txtInvoiceUSD20).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD20 = parseFloat(valHPIUSD20.replace(",", "")) || 0;
            var numberInvoiceUSD20 = parseFloat(valInvoiceUSD20.replace(",", "")) || 0;

            var total = numberInvoiceUSD20 - numberHPIUSD20
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD20).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary21() {
            var txtHPIUSD21 = '<%= txtHPIUSD21.ClientID %>';
            var txtInvoiceUSD21 = '<%= txtInvoiceUSD21.ClientID %>';
            var lblIncomeUSD21 = '<%= lblIncomeUSD21.ClientID %>';

            var valHPIUSD21 = document.getElementById(txtHPIUSD21).value;
            var valInvoiceUSD21 = document.getElementById(txtInvoiceUSD21).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD21 = parseFloat(valHPIUSD21.replace(",", "")) || 0;
            var numberInvoiceUSD21 = parseFloat(valInvoiceUSD21.replace(",", "")) || 0;

            var total = numberInvoiceUSD21 - numberHPIUSD21
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD21).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary22() {
            var txtHPIUSD22 = '<%= txtHPIUSD22.ClientID %>';
            var txtInvoiceUSD22 = '<%= txtInvoiceUSD22.ClientID %>';
            var lblIncomeUSD22 = '<%= lblIncomeUSD22.ClientID %>';

            var valHPIUSD22 = document.getElementById(txtHPIUSD22).value;
            var valInvoiceUSD22 = document.getElementById(txtInvoiceUSD22).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD22 = parseFloat(valHPIUSD22.replace(",", "")) || 0;
            var numberInvoiceUSD22 = parseFloat(valInvoiceUSD22.replace(",", "")) || 0;

            var total = numberInvoiceUSD22 - numberHPIUSD22
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD22).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary23() {
            var txtHPIUSD23 = '<%= txtHPIUSD23.ClientID %>';
            var txtInvoiceUSD23 = '<%= txtInvoiceUSD23.ClientID %>';
            var lblIncomeUSD23 = '<%= lblIncomeUSD23.ClientID %>';

            var valHPIUSD23 = document.getElementById(txtHPIUSD23).value;
            var valInvoiceUSD23 = document.getElementById(txtInvoiceUSD23).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD23 = parseFloat(valHPIUSD23.replace(",", "")) || 0;
            var numberInvoiceUSD23 = parseFloat(valInvoiceUSD23.replace(",", "")) || 0;

            var total = numberInvoiceUSD23 - numberHPIUSD23
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD23).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary24() {
            var txtHPIUSD24 = '<%= txtHPIUSD24.ClientID %>';
            var txtInvoiceUSD24 = '<%= txtInvoiceUSD24.ClientID %>';
            var lblIncomeUSD24 = '<%= lblIncomeUSD24.ClientID %>';

            var valHPIUSD24 = document.getElementById(txtHPIUSD24).value;
            var valInvoiceUSD24 = document.getElementById(txtInvoiceUSD24).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD24 = parseFloat(valHPIUSD24.replace(",", "")) || 0;
            var numberInvoiceUSD24 = parseFloat(valInvoiceUSD24.replace(",", "")) || 0;

            var total = numberInvoiceUSD24 - numberHPIUSD24
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD24).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary25() {
            var txtHPIUSD25 = '<%= txtHPIUSD25.ClientID %>';
            var txtInvoiceUSD25 = '<%= txtInvoiceUSD25.ClientID %>';
            var lblIncomeUSD25 = '<%= lblIncomeUSD25.ClientID %>';

            var valHPIUSD25 = document.getElementById(txtHPIUSD25).value;
            var valInvoiceUSD25 = document.getElementById(txtInvoiceUSD25).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD25 = parseFloat(valHPIUSD25.replace(",", "")) || 0;
            var numberInvoiceUSD25 = parseFloat(valInvoiceUSD25.replace(",", "")) || 0;

            var total = numberInvoiceUSD25 - numberHPIUSD25
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD25).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary26() {
            var txtHPIUSD26 = '<%= txtHPIUSD26.ClientID %>';
            var txtInvoiceUSD26 = '<%= txtInvoiceUSD26.ClientID %>';
            var lblIncomeUSD26 = '<%= lblIncomeUSD26.ClientID %>';

            var valHPIUSD26 = document.getElementById(txtHPIUSD26).value;
            var valInvoiceUSD26 = document.getElementById(txtInvoiceUSD26).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD26 = parseFloat(valHPIUSD26.replace(",", "")) || 0;
            var numberInvoiceUSD26 = parseFloat(valInvoiceUSD26.replace(",", "")) || 0;

            var total = numberInvoiceUSD26 - numberHPIUSD26
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD26).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary27() {
            var txtHPIUSD27 = '<%= txtHPIUSD27.ClientID %>';
            var txtInvoiceUSD27 = '<%= txtInvoiceUSD27.ClientID %>';
            var lblIncomeUSD27 = '<%= lblIncomeUSD27.ClientID %>';

            var valHPIUSD27 = document.getElementById(txtHPIUSD27).value;
            var valInvoiceUSD27 = document.getElementById(txtInvoiceUSD27).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD27 = parseFloat(valHPIUSD27.replace(",", "")) || 0;
            var numberInvoiceUSD27 = parseFloat(valInvoiceUSD27.replace(",", "")) || 0;

            var total = numberInvoiceUSD27 - numberHPIUSD27
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD27).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary28() {
            var txtHPIUSD28 = '<%= txtHPIUSD28.ClientID %>';
            var txtInvoiceUSD28 = '<%= txtInvoiceUSD28.ClientID %>';
            var lblIncomeUSD28 = '<%= lblIncomeUSD28.ClientID %>';

            var valHPIUSD28 = document.getElementById(txtHPIUSD28).value;
            var valInvoiceUSD28 = document.getElementById(txtInvoiceUSD28).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD28 = parseFloat(valHPIUSD28.replace(",", "")) || 0;
            var numberInvoiceUSD28 = parseFloat(valInvoiceUSD28.replace(",", "")) || 0;

            var total = numberInvoiceUSD28 - numberHPIUSD28
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD28).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary29() {
            var txtHPIUSD29 = '<%= txtHPIUSD29.ClientID %>';
            var txtInvoiceUSD29 = '<%= txtInvoiceUSD29.ClientID %>';
            var lblIncomeUSD29 = '<%= lblIncomeUSD29.ClientID %>';

            var valHPIUSD29 = document.getElementById(txtHPIUSD29).value;
            var valInvoiceUSD29 = document.getElementById(txtInvoiceUSD29).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD29 = parseFloat(valHPIUSD29.replace(",", "")) || 0;
            var numberInvoiceUSD29 = parseFloat(valInvoiceUSD29.replace(",", "")) || 0;

            var total = numberInvoiceUSD29 - numberHPIUSD29
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD29).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary30() {
            var txtHPIUSD30 = '<%= txtHPIUSD30.ClientID %>';
            var txtInvoiceUSD30 = '<%= txtInvoiceUSD30.ClientID %>';
            var lblIncomeUSD30 = '<%= lblIncomeUSD30.ClientID %>';

            var valHPIUSD30 = document.getElementById(txtHPIUSD30).value;
            var valInvoiceUSD30 = document.getElementById(txtInvoiceUSD30).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD30 = parseFloat(valHPIUSD30.replace(",", "")) || 0;
            var numberInvoiceUSD30 = parseFloat(valInvoiceUSD30.replace(",", "")) || 0;

            var total = numberInvoiceUSD30 - numberHPIUSD30
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD30).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary31() {
            var txtHPIUSD31 = '<%= txtHPIUSD31.ClientID %>';
            var txtInvoiceUSD31 = '<%= txtInvoiceUSD31.ClientID %>';
            var lblIncomeUSD31 = '<%= lblIncomeUSD31.ClientID %>';

            var valHPIUSD31 = document.getElementById(txtHPIUSD31).value;
            var valInvoiceUSD31 = document.getElementById(txtInvoiceUSD31).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD31 = parseFloat(valHPIUSD31.replace(",", "")) || 0;
            var numberInvoiceUSD31 = parseFloat(valInvoiceUSD31.replace(",", "")) || 0;

            var total = numberInvoiceUSD31 - numberHPIUSD31
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD31).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary32() {
            var txtHPIUSD32 = '<%= txtHPIUSD32.ClientID %>';
            var txtInvoiceUSD32 = '<%= txtInvoiceUSD32.ClientID %>';
            var lblIncomeUSD32 = '<%= lblIncomeUSD32.ClientID %>';

            var valHPIUSD32 = document.getElementById(txtHPIUSD32).value;
            var valInvoiceUSD32 = document.getElementById(txtInvoiceUSD32).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD32 = parseFloat(valHPIUSD32.replace(",", "")) || 0;
            var numberInvoiceUSD32 = parseFloat(valInvoiceUSD32.replace(",", "")) || 0;

            var total = numberInvoiceUSD32 - numberHPIUSD32
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD32).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }
        function calcUSDSummary33() {
            var txtHPIUSD33 = '<%= txtHPIUSD33.ClientID %>';
            var txtInvoiceUSD33 = '<%= txtInvoiceUSD33.ClientID %>';
            var lblIncomeUSD33 = '<%= lblIncomeUSD33.ClientID %>';

            var valHPIUSD33 = document.getElementById(txtHPIUSD33).value;
            var valInvoiceUSD33 = document.getElementById(txtInvoiceUSD33).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD33 = parseFloat(valHPIUSD33.replace(",", "")) || 0;
            var numberInvoiceUSD33 = parseFloat(valInvoiceUSD33.replace(",", "")) || 0;

            var total = numberInvoiceUSD33 - numberHPIUSD33
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD33).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }

        function calcUSDSummary34() {
            var txtHPIUSD34 = '<%= txtHPIUSD34.ClientID %>';
            var txtInvoiceUSD34 = '<%= txtInvoiceUSD34.ClientID %>';
            var lblIncomeUSD34 = '<%= lblIncomeUSD34.ClientID %>';

            var valHPIUSD34 = document.getElementById(txtHPIUSD34).value;
            var valInvoiceUSD34 = document.getElementById(txtInvoiceUSD34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD34 = parseFloat(valHPIUSD34.replace(",", "")) || 0;
            var numberInvoiceUSD34 = parseFloat(valInvoiceUSD34.replace(",", "")) || 0;

            var total = numberInvoiceUSD34 - numberHPIUSD34
            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSD34).textContent = result;
            caclTotalHPIUSDSummary();
            caclTotalInvoiceUSDSummary();
            caclTotalIncomeUSDSummary();
        }

        function caclTotalHPIIDRSummary() {
            var txtHPIRP1 = '<%= txtHPIRP1.ClientID %>';
            var txtHPIRP2 = '<%= txtHPIRP2.ClientID %>';
            var txtHPIRP3 = '<%= txtHPIRP3.ClientID %>';
            var txtHPIRP4 = '<%= txtHPIRP4.ClientID %>';
            var txtHPIRP5 = '<%= txtHPIRP5.ClientID %>';

            var txtHPIRP6 = '<%= txtHPIRP6.ClientID %>';
            var txtHPIRP7 = '<%= txtHPIRP7.ClientID %>';
            var txtHPIRP8 = '<%= txtHPIRP8.ClientID %>';
            var txtHPIRP9 = '<%= txtHPIRP9.ClientID %>';
            var txtHPIRP10 = '<%= txtHPIRP10.ClientID %>';

            var txtHPIRP11 = '<%= txtHPIRP11.ClientID %>';
            var txtHPIRP12 = '<%= txtHPIRP12.ClientID %>';
            var txtHPIRP13 = '<%= txtHPIRP13.ClientID %>';
            var txtHPIRP14 = '<%= txtHPIRP14.ClientID %>';
            var txtHPIRP15 = '<%= txtHPIRP15.ClientID %>';

            var txtHPIRP16 = '<%= txtHPIRP16.ClientID %>';
            var txtHPIRP17 = '<%= txtHPIRP17.ClientID %>';
            var txtHPIRP18 = '<%= txtHPIRP18.ClientID %>';
            var txtHPIRP19 = '<%= txtHPIRP19.ClientID %>';
            var txtHPIRP20 = '<%= txtHPIRP11.ClientID %>';

            var txtHPIRP21 = '<%= txtHPIRP21.ClientID %>';
            var txtHPIRP22 = '<%= txtHPIRP22.ClientID %>';
            var txtHPIRP23 = '<%= txtHPIRP23.ClientID %>';
            var txtHPIRP24 = '<%= txtHPIRP24.ClientID %>';
            var txtHPIRP25 = '<%= txtHPIRP25.ClientID %>';

            var txtHPIRP26 = '<%= txtHPIRP26.ClientID %>';
            var txtHPIRP27 = '<%= txtHPIRP27.ClientID %>';
            var txtHPIRP28 = '<%= txtHPIRP28.ClientID %>';
            var txtHPIRP29 = '<%= txtHPIRP29.ClientID %>';
            var txtHPIRP30 = '<%= txtHPIRP30.ClientID %>';

            var txtHPIRP31 = '<%= txtHPIRP31.ClientID %>';
            var txtHPIRP32 = '<%= txtHPIRP32.ClientID %>';
            var txtHPIRP33 = '<%= txtHPIRP33.ClientID %>';
            var txtHPIRP34 = '<%= txtHPIRP34.ClientID %>';

            var lblHPIRPTotal = '<%= lblHPIRPTotal.ClientID %>';

            var valHPIRP1 = document.getElementById(txtHPIRP1).value;
            var valHPIRP2 = document.getElementById(txtHPIRP2).value;
            var valHPIRP3 = document.getElementById(txtHPIRP3).value;
            var valHPIRP4 = document.getElementById(txtHPIRP4).value;
            var valHPIRP5 = document.getElementById(txtHPIRP5).value;

            var valHPIRP6 = document.getElementById(txtHPIRP6).value;
            var valHPIRP7 = document.getElementById(txtHPIRP7).value;
            var valHPIRP8 = document.getElementById(txtHPIRP8).value;
            var valHPIRP9 = document.getElementById(txtHPIRP9).value;
            var valHPIRP10 = document.getElementById(txtHPIRP10).value;

            var valHPIRP11 = document.getElementById(txtHPIRP11).value;
            var valHPIRP12 = document.getElementById(txtHPIRP12).value;
            var valHPIRP13 = document.getElementById(txtHPIRP13).value;
            var valHPIRP14 = document.getElementById(txtHPIRP14).value;
            var valHPIRP15 = document.getElementById(txtHPIRP15).value;

            var valHPIRP16 = document.getElementById(txtHPIRP16).value;
            var valHPIRP17 = document.getElementById(txtHPIRP17).value;
            var valHPIRP18 = document.getElementById(txtHPIRP18).value;
            var valHPIRP19 = document.getElementById(txtHPIRP19).value;
            var valHPIRP20 = document.getElementById(txtHPIRP20).value;

            var valHPIRP21 = document.getElementById(txtHPIRP21).value;
            var valHPIRP22 = document.getElementById(txtHPIRP22).value;
            var valHPIRP23 = document.getElementById(txtHPIRP23).value;
            var valHPIRP24 = document.getElementById(txtHPIRP24).value;
            var valHPIRP25 = document.getElementById(txtHPIRP25).value;

            var valHPIRP26 = document.getElementById(txtHPIRP26).value;
            var valHPIRP27 = document.getElementById(txtHPIRP27).value;
            var valHPIRP28 = document.getElementById(txtHPIRP28).value;
            var valHPIRP29 = document.getElementById(txtHPIRP29).value;
            var valHPIRP30 = document.getElementById(txtHPIRP30).value;

            var valHPIRP31 = document.getElementById(txtHPIRP31).value;
            var valHPIRP32 = document.getElementById(txtHPIRP32).value;
            var valHPIRP33 = document.getElementById(txtHPIRP33).value;
            var valHPIRP34 = document.getElementById(txtHPIRP34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIRP1 = parseFloat(valHPIRP1.replace(",", "")) || 0;
            var numberHPIRP2 = parseFloat(valHPIRP2.replace(",", "")) || 0;
            var numberHPIRP3 = parseFloat(valHPIRP3.replace(",", "")) || 0;
            var numberHPIRP4 = parseFloat(valHPIRP4.replace(",", "")) || 0;
            var numberHPIRP5 = parseFloat(valHPIRP5.replace(",", "")) || 0;

            var numberHPIRP6 = parseFloat(valHPIRP6.replace(",", "")) || 0;
            var numberHPIRP7 = parseFloat(valHPIRP7.replace(",", "")) || 0;
            var numberHPIRP8 = parseFloat(valHPIRP8.replace(",", "")) || 0;
            var numberHPIRP9 = parseFloat(valHPIRP9.replace(",", "")) || 0;
            var numberHPIRP10 = parseFloat(valHPIRP10.replace(",", "")) || 0;

            var numberHPIRP11 = parseFloat(valHPIRP11.replace(",", "")) || 0;
            var numberHPIRP12 = parseFloat(valHPIRP12.replace(",", "")) || 0;
            var numberHPIRP13 = parseFloat(valHPIRP13.replace(",", "")) || 0;
            var numberHPIRP14 = parseFloat(valHPIRP14.replace(",", "")) || 0;
            var numberHPIRP15 = parseFloat(valHPIRP15.replace(",", "")) || 0;

            var numberHPIRP16 = parseFloat(valHPIRP16.replace(",", "")) || 0;
            var numberHPIRP17 = parseFloat(valHPIRP17.replace(",", "")) || 0;
            var numberHPIRP18 = parseFloat(valHPIRP18.replace(",", "")) || 0;
            var numberHPIRP19 = parseFloat(valHPIRP19.replace(",", "")) || 0;
            var numberHPIRP20 = parseFloat(valHPIRP20.replace(",", "")) || 0;

            var numberHPIRP21 = parseFloat(valHPIRP21.replace(",", "")) || 0;
            var numberHPIRP22 = parseFloat(valHPIRP22.replace(",", "")) || 0;
            var numberHPIRP23 = parseFloat(valHPIRP23.replace(",", "")) || 0;
            var numberHPIRP24 = parseFloat(valHPIRP24.replace(",", "")) || 0;
            var numberHPIRP25 = parseFloat(valHPIRP25.replace(",", "")) || 0;

            var numberHPIRP26 = parseFloat(valHPIRP26.replace(",", "")) || 0;
            var numberHPIRP27 = parseFloat(valHPIRP27.replace(",", "")) || 0;
            var numberHPIRP28 = parseFloat(valHPIRP28.replace(",", "")) || 0;
            var numberHPIRP29 = parseFloat(valHPIRP29.replace(",", "")) || 0;
            var numberHPIRP30 = parseFloat(valHPIRP30.replace(",", "")) || 0;

            var numberHPIRP31 = parseFloat(valHPIRP31.replace(",", "")) || 0;
            var numberHPIRP32 = parseFloat(valHPIRP32.replace(",", "")) || 0;
            var numberHPIRP33 = parseFloat(valHPIRP33.replace(",", "")) || 0;
            var numberHPIRP34 = parseFloat(valHPIRP34.replace(",", "")) || 0;

            var total = numberHPIRP1 + numberHPIRP2 + numberHPIRP3 + numberHPIRP4 + numberHPIRP5 +
                numberHPIRP6 + numberHPIRP7 + numberHPIRP8 + numberHPIRP9 + numberHPIRP10 +
                numberHPIRP11 + numberHPIRP12 + numberHPIRP13 + numberHPIRP14 + numberHPIRP15 +
                numberHPIRP16 + numberHPIRP17 + numberHPIRP18 + numberHPIRP19 + numberHPIRP20 +
                numberHPIRP21 + numberHPIRP22 + numberHPIRP23 + numberHPIRP24 + numberHPIRP25 +
                numberHPIRP26 + numberHPIRP27 + numberHPIRP28 + numberHPIRP29 + numberHPIRP30 +
                numberHPIRP31 + numberHPIRP32 + numberHPIRP33 + numberHPIRP34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblHPIRPTotal).textContent = result;
        }

        function caclTotalHPIUSDSummary() {
            var txtHPIUSD1 = '<%= txtHPIUSD1.ClientID %>';
            var txtHPIUSD2 = '<%= txtHPIUSD2.ClientID %>';
            var txtHPIUSD3 = '<%= txtHPIUSD3.ClientID %>';
            var txtHPIUSD4 = '<%= txtHPIUSD4.ClientID %>';
            var txtHPIUSD5 = '<%= txtHPIUSD5.ClientID %>';

            var txtHPIUSD6 = '<%= txtHPIUSD6.ClientID %>';
            var txtHPIUSD7 = '<%= txtHPIUSD7.ClientID %>';
            var txtHPIUSD8 = '<%= txtHPIUSD8.ClientID %>';
            var txtHPIUSD9 = '<%= txtHPIUSD9.ClientID %>';
            var txtHPIUSD10 = '<%= txtHPIUSD10.ClientID %>';

            var txtHPIUSD11 = '<%= txtHPIUSD11.ClientID %>';
            var txtHPIUSD12 = '<%= txtHPIUSD12.ClientID %>';
            var txtHPIUSD13 = '<%= txtHPIUSD13.ClientID %>';
            var txtHPIUSD14 = '<%= txtHPIUSD14.ClientID %>';
            var txtHPIUSD15 = '<%= txtHPIUSD15.ClientID %>';

            var txtHPIUSD16 = '<%= txtHPIUSD16.ClientID %>';
            var txtHPIUSD17 = '<%= txtHPIUSD17.ClientID %>';
            var txtHPIUSD18 = '<%= txtHPIUSD18.ClientID %>';
            var txtHPIUSD19 = '<%= txtHPIUSD19.ClientID %>';
            var txtHPIUSD20 = '<%= txtHPIUSD11.ClientID %>';

            var txtHPIUSD21 = '<%= txtHPIUSD21.ClientID %>';
            var txtHPIUSD22 = '<%= txtHPIUSD22.ClientID %>';
            var txtHPIUSD23 = '<%= txtHPIUSD23.ClientID %>';
            var txtHPIUSD24 = '<%= txtHPIUSD24.ClientID %>';
            var txtHPIUSD25 = '<%= txtHPIUSD25.ClientID %>';

            var txtHPIUSD26 = '<%= txtHPIUSD26.ClientID %>';
            var txtHPIUSD27 = '<%= txtHPIUSD27.ClientID %>';
            var txtHPIUSD28 = '<%= txtHPIUSD28.ClientID %>';
            var txtHPIUSD29 = '<%= txtHPIUSD29.ClientID %>';
            var txtHPIUSD30 = '<%= txtHPIUSD30.ClientID %>';

            var txtHPIUSD31 = '<%= txtHPIUSD31.ClientID %>';
            var txtHPIUSD32 = '<%= txtHPIUSD32.ClientID %>';
            var txtHPIUSD33 = '<%= txtHPIUSD33.ClientID %>';
            var txtHPIUSD34 = '<%= txtHPIUSD34.ClientID %>';

            var lblHPIUSDTotal = '<%= lblHPIUSDTotal.ClientID %>';

            var valHPIUSD1 = document.getElementById(txtHPIUSD1).value;
            var valHPIUSD2 = document.getElementById(txtHPIUSD2).value;
            var valHPIUSD3 = document.getElementById(txtHPIUSD3).value;
            var valHPIUSD4 = document.getElementById(txtHPIUSD4).value;
            var valHPIUSD5 = document.getElementById(txtHPIUSD5).value;

            var valHPIUSD6 = document.getElementById(txtHPIUSD6).value;
            var valHPIUSD7 = document.getElementById(txtHPIUSD7).value;
            var valHPIUSD8 = document.getElementById(txtHPIUSD8).value;
            var valHPIUSD9 = document.getElementById(txtHPIUSD9).value;
            var valHPIUSD10 = document.getElementById(txtHPIUSD10).value;

            var valHPIUSD11 = document.getElementById(txtHPIUSD11).value;
            var valHPIUSD12 = document.getElementById(txtHPIUSD12).value;
            var valHPIUSD13 = document.getElementById(txtHPIUSD13).value;
            var valHPIUSD14 = document.getElementById(txtHPIUSD14).value;
            var valHPIUSD15 = document.getElementById(txtHPIUSD15).value;

            var valHPIUSD16 = document.getElementById(txtHPIUSD16).value;
            var valHPIUSD17 = document.getElementById(txtHPIUSD17).value;
            var valHPIUSD18 = document.getElementById(txtHPIUSD18).value;
            var valHPIUSD19 = document.getElementById(txtHPIUSD19).value;
            var valHPIUSD20 = document.getElementById(txtHPIUSD20).value;

            var valHPIUSD21 = document.getElementById(txtHPIUSD21).value;
            var valHPIUSD22 = document.getElementById(txtHPIUSD22).value;
            var valHPIUSD23 = document.getElementById(txtHPIUSD23).value;
            var valHPIUSD24 = document.getElementById(txtHPIUSD24).value;
            var valHPIUSD25 = document.getElementById(txtHPIUSD25).value;

            var valHPIUSD26 = document.getElementById(txtHPIUSD26).value;
            var valHPIUSD27 = document.getElementById(txtHPIUSD27).value;
            var valHPIUSD28 = document.getElementById(txtHPIUSD28).value;
            var valHPIUSD29 = document.getElementById(txtHPIUSD29).value;
            var valHPIUSD30 = document.getElementById(txtHPIUSD30).value;

            var valHPIUSD31 = document.getElementById(txtHPIUSD31).value;
            var valHPIUSD32 = document.getElementById(txtHPIUSD32).value;
            var valHPIUSD33 = document.getElementById(txtHPIUSD33).value;
            var valHPIUSD34 = document.getElementById(txtHPIUSD34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberHPIUSD1 = parseFloat(valHPIUSD1.replace(",", "")) || 0;
            var numberHPIUSD2 = parseFloat(valHPIUSD2.replace(",", "")) || 0;
            var numberHPIUSD3 = parseFloat(valHPIUSD3.replace(",", "")) || 0;
            var numberHPIUSD4 = parseFloat(valHPIUSD4.replace(",", "")) || 0;
            var numberHPIUSD5 = parseFloat(valHPIUSD5.replace(",", "")) || 0;

            var numberHPIUSD6 = parseFloat(valHPIUSD6.replace(",", "")) || 0;
            var numberHPIUSD7 = parseFloat(valHPIUSD7.replace(",", "")) || 0;
            var numberHPIUSD8 = parseFloat(valHPIUSD8.replace(",", "")) || 0;
            var numberHPIUSD9 = parseFloat(valHPIUSD9.replace(",", "")) || 0;
            var numberHPIUSD10 = parseFloat(valHPIUSD10.replace(",", "")) || 0;

            var numberHPIUSD11 = parseFloat(valHPIUSD11.replace(",", "")) || 0;
            var numberHPIUSD12 = parseFloat(valHPIUSD12.replace(",", "")) || 0;
            var numberHPIUSD13 = parseFloat(valHPIUSD13.replace(",", "")) || 0;
            var numberHPIUSD14 = parseFloat(valHPIUSD14.replace(",", "")) || 0;
            var numberHPIUSD15 = parseFloat(valHPIUSD15.replace(",", "")) || 0;

            var numberHPIUSD16 = parseFloat(valHPIUSD16.replace(",", "")) || 0;
            var numberHPIUSD17 = parseFloat(valHPIUSD17.replace(",", "")) || 0;
            var numberHPIUSD18 = parseFloat(valHPIUSD18.replace(",", "")) || 0;
            var numberHPIUSD19 = parseFloat(valHPIUSD19.replace(",", "")) || 0;
            var numberHPIUSD20 = parseFloat(valHPIUSD20.replace(",", "")) || 0;

            var numberHPIUSD21 = parseFloat(valHPIUSD21.replace(",", "")) || 0;
            var numberHPIUSD22 = parseFloat(valHPIUSD22.replace(",", "")) || 0;
            var numberHPIUSD23 = parseFloat(valHPIUSD23.replace(",", "")) || 0;
            var numberHPIUSD24 = parseFloat(valHPIUSD24.replace(",", "")) || 0;
            var numberHPIUSD25 = parseFloat(valHPIUSD25.replace(",", "")) || 0;

            var numberHPIUSD26 = parseFloat(valHPIUSD26.replace(",", "")) || 0;
            var numberHPIUSD27 = parseFloat(valHPIUSD27.replace(",", "")) || 0;
            var numberHPIUSD28 = parseFloat(valHPIUSD28.replace(",", "")) || 0;
            var numberHPIUSD29 = parseFloat(valHPIUSD29.replace(",", "")) || 0;
            var numberHPIUSD30 = parseFloat(valHPIUSD30.replace(",", "")) || 0;

            var numberHPIUSD31 = parseFloat(valHPIUSD31.replace(",", "")) || 0;
            var numberHPIUSD32 = parseFloat(valHPIUSD32.replace(",", "")) || 0;
            var numberHPIUSD33 = parseFloat(valHPIUSD33.replace(",", "")) || 0;
            var numberHPIUSD34 = parseFloat(valHPIUSD34.replace(",", "")) || 0;

            var total = numberHPIUSD1 + numberHPIUSD2 + numberHPIUSD3 + numberHPIUSD4 + numberHPIUSD5 +
                numberHPIUSD6 + numberHPIUSD7 + numberHPIUSD8 + numberHPIUSD9 + numberHPIUSD10 +
                numberHPIUSD11 + numberHPIUSD12 + numberHPIUSD13 + numberHPIUSD14 + numberHPIUSD15 +
                numberHPIUSD16 + numberHPIUSD17 + numberHPIUSD18 + numberHPIUSD19 + numberHPIUSD20 +
                numberHPIUSD21 + numberHPIUSD22 + numberHPIUSD23 + numberHPIUSD24 + numberHPIUSD25 +
                numberHPIUSD26 + numberHPIUSD27 + numberHPIUSD28 + numberHPIUSD29 + numberHPIUSD30 +
                numberHPIUSD31 + numberHPIUSD32 + numberHPIUSD33 + numberHPIUSD34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblHPIUSDTotal).textContent = result;
        }

        function caclTotalInvoiceIDRSummary() {
            var txtInvoiceRP1 = '<%= txtInvoiceRP1.ClientID %>';
            var txtInvoiceRP2 = '<%= txtInvoiceRP2.ClientID %>';
            var txtInvoiceRP3 = '<%= txtInvoiceRP3.ClientID %>';
            var txtInvoiceRP4 = '<%= txtInvoiceRP4.ClientID %>';
            var txtInvoiceRP5 = '<%= txtInvoiceRP5.ClientID %>';

            var txtInvoiceRP6 = '<%= txtInvoiceRP6.ClientID %>';
            var txtInvoiceRP7 = '<%= txtInvoiceRP7.ClientID %>';
            var txtInvoiceRP8 = '<%= txtInvoiceRP8.ClientID %>';
            var txtInvoiceRP9 = '<%= txtInvoiceRP9.ClientID %>';
            var txtInvoiceRP10 = '<%= txtInvoiceRP10.ClientID %>';

            var txtInvoiceRP11 = '<%= txtInvoiceRP11.ClientID %>';
            var txtInvoiceRP12 = '<%= txtInvoiceRP12.ClientID %>';
            var txtInvoiceRP13 = '<%= txtInvoiceRP13.ClientID %>';
            var txtInvoiceRP14 = '<%= txtInvoiceRP14.ClientID %>';
            var txtInvoiceRP15 = '<%= txtInvoiceRP15.ClientID %>';

            var txtInvoiceRP16 = '<%= txtInvoiceRP16.ClientID %>';
            var txtInvoiceRP17 = '<%= txtInvoiceRP17.ClientID %>';
            var txtInvoiceRP18 = '<%= txtInvoiceRP18.ClientID %>';
            var txtInvoiceRP19 = '<%= txtInvoiceRP19.ClientID %>';
            var txtInvoiceRP20 = '<%= txtInvoiceRP11.ClientID %>';

            var txtInvoiceRP21 = '<%= txtInvoiceRP21.ClientID %>';
            var txtInvoiceRP22 = '<%= txtInvoiceRP22.ClientID %>';
            var txtInvoiceRP23 = '<%= txtInvoiceRP23.ClientID %>';
            var txtInvoiceRP24 = '<%= txtInvoiceRP24.ClientID %>';
            var txtInvoiceRP25 = '<%= txtInvoiceRP25.ClientID %>';

            var txtInvoiceRP26 = '<%= txtInvoiceRP26.ClientID %>';
            var txtInvoiceRP27 = '<%= txtInvoiceRP27.ClientID %>';
            var txtInvoiceRP28 = '<%= txtInvoiceRP28.ClientID %>';
            var txtInvoiceRP29 = '<%= txtInvoiceRP29.ClientID %>';
            var txtInvoiceRP30 = '<%= txtInvoiceRP30.ClientID %>';

            var txtInvoiceRP31 = '<%= txtInvoiceRP31.ClientID %>';
            var txtInvoiceRP32 = '<%= txtInvoiceRP32.ClientID %>';
            var txtInvoiceRP33 = '<%= txtInvoiceRP33.ClientID %>';
            var txtInvoiceRP34 = '<%= txtInvoiceRP34.ClientID %>';

            var lblInvoiceRPTotal = '<%= lblInvoiceIDRTotal.ClientID %>';

            var valInvoiceRP1 = document.getElementById(txtInvoiceRP1).value;
            var valInvoiceRP2 = document.getElementById(txtInvoiceRP2).value;
            var valInvoiceRP3 = document.getElementById(txtInvoiceRP3).value;
            var valInvoiceRP4 = document.getElementById(txtInvoiceRP4).value;
            var valInvoiceRP5 = document.getElementById(txtInvoiceRP5).value;

            var valInvoiceRP6 = document.getElementById(txtInvoiceRP6).value;
            var valInvoiceRP7 = document.getElementById(txtInvoiceRP7).value;
            var valInvoiceRP8 = document.getElementById(txtInvoiceRP8).value;
            var valInvoiceRP9 = document.getElementById(txtInvoiceRP9).value;
            var valInvoiceRP10 = document.getElementById(txtInvoiceRP10).value;

            var valInvoiceRP11 = document.getElementById(txtInvoiceRP11).value;
            var valInvoiceRP12 = document.getElementById(txtInvoiceRP12).value;
            var valInvoiceRP13 = document.getElementById(txtInvoiceRP13).value;
            var valInvoiceRP14 = document.getElementById(txtInvoiceRP14).value;
            var valInvoiceRP15 = document.getElementById(txtInvoiceRP15).value;

            var valInvoiceRP16 = document.getElementById(txtInvoiceRP16).value;
            var valInvoiceRP17 = document.getElementById(txtInvoiceRP17).value;
            var valInvoiceRP18 = document.getElementById(txtInvoiceRP18).value;
            var valInvoiceRP19 = document.getElementById(txtInvoiceRP19).value;
            var valInvoiceRP20 = document.getElementById(txtInvoiceRP20).value;

            var valInvoiceRP21 = document.getElementById(txtInvoiceRP21).value;
            var valInvoiceRP22 = document.getElementById(txtInvoiceRP22).value;
            var valInvoiceRP23 = document.getElementById(txtInvoiceRP23).value;
            var valInvoiceRP24 = document.getElementById(txtInvoiceRP24).value;
            var valInvoiceRP25 = document.getElementById(txtInvoiceRP25).value;

            var valInvoiceRP26 = document.getElementById(txtInvoiceRP26).value;
            var valInvoiceRP27 = document.getElementById(txtInvoiceRP27).value;
            var valInvoiceRP28 = document.getElementById(txtInvoiceRP28).value;
            var valInvoiceRP29 = document.getElementById(txtInvoiceRP29).value;
            var valInvoiceRP30 = document.getElementById(txtInvoiceRP30).value;

            var valInvoiceRP31 = document.getElementById(txtInvoiceRP31).value;
            var valInvoiceRP32 = document.getElementById(txtInvoiceRP32).value;
            var valInvoiceRP33 = document.getElementById(txtInvoiceRP33).value;
            var valInvoiceRP34 = document.getElementById(txtInvoiceRP34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberInvoiceRP1 = parseFloat(valInvoiceRP1.replace(",", "")) || 0;
            var numberInvoiceRP2 = parseFloat(valInvoiceRP2.replace(",", "")) || 0;
            var numberInvoiceRP3 = parseFloat(valInvoiceRP3.replace(",", "")) || 0;
            var numberInvoiceRP4 = parseFloat(valInvoiceRP4.replace(",", "")) || 0;
            var numberInvoiceRP5 = parseFloat(valInvoiceRP5.replace(",", "")) || 0;

            var numberInvoiceRP6 = parseFloat(valInvoiceRP6.replace(",", "")) || 0;
            var numberInvoiceRP7 = parseFloat(valInvoiceRP7.replace(",", "")) || 0;
            var numberInvoiceRP8 = parseFloat(valInvoiceRP8.replace(",", "")) || 0;
            var numberInvoiceRP9 = parseFloat(valInvoiceRP9.replace(",", "")) || 0;
            var numberInvoiceRP10 = parseFloat(valInvoiceRP10.replace(",", "")) || 0;

            var numberInvoiceRP11 = parseFloat(valInvoiceRP11.replace(",", "")) || 0;
            var numberInvoiceRP12 = parseFloat(valInvoiceRP12.replace(",", "")) || 0;
            var numberInvoiceRP13 = parseFloat(valInvoiceRP13.replace(",", "")) || 0;
            var numberInvoiceRP14 = parseFloat(valInvoiceRP14.replace(",", "")) || 0;
            var numberInvoiceRP15 = parseFloat(valInvoiceRP15.replace(",", "")) || 0;

            var numberInvoiceRP16 = parseFloat(valInvoiceRP16.replace(",", "")) || 0;
            var numberInvoiceRP17 = parseFloat(valInvoiceRP17.replace(",", "")) || 0;
            var numberInvoiceRP18 = parseFloat(valInvoiceRP18.replace(",", "")) || 0;
            var numberInvoiceRP19 = parseFloat(valInvoiceRP19.replace(",", "")) || 0;
            var numberInvoiceRP20 = parseFloat(valInvoiceRP20.replace(",", "")) || 0;

            var numberInvoiceRP21 = parseFloat(valInvoiceRP21.replace(",", "")) || 0;
            var numberInvoiceRP22 = parseFloat(valInvoiceRP22.replace(",", "")) || 0;
            var numberInvoiceRP23 = parseFloat(valInvoiceRP23.replace(",", "")) || 0;
            var numberInvoiceRP24 = parseFloat(valInvoiceRP24.replace(",", "")) || 0;
            var numberInvoiceRP25 = parseFloat(valInvoiceRP25.replace(",", "")) || 0;

            var numberInvoiceRP26 = parseFloat(valInvoiceRP26.replace(",", "")) || 0;
            var numberInvoiceRP27 = parseFloat(valInvoiceRP27.replace(",", "")) || 0;
            var numberInvoiceRP28 = parseFloat(valInvoiceRP28.replace(",", "")) || 0;
            var numberInvoiceRP29 = parseFloat(valInvoiceRP29.replace(",", "")) || 0;
            var numberInvoiceRP30 = parseFloat(valInvoiceRP30.replace(",", "")) || 0;

            var numberInvoiceRP31 = parseFloat(valInvoiceRP31.replace(",", "")) || 0;
            var numberInvoiceRP32 = parseFloat(valInvoiceRP32.replace(",", "")) || 0;
            var numberInvoiceRP33 = parseFloat(valInvoiceRP33.replace(",", "")) || 0;
            var numberInvoiceRP34 = parseFloat(valInvoiceRP34.replace(",", "")) || 0;

            var total = numberInvoiceRP1 + numberInvoiceRP2 + numberInvoiceRP3 + numberInvoiceRP4 + numberInvoiceRP5 +
                numberInvoiceRP6 + numberInvoiceRP7 + numberInvoiceRP8 + numberInvoiceRP9 + numberInvoiceRP10 +
                numberInvoiceRP11 + numberInvoiceRP12 + numberInvoiceRP13 + numberInvoiceRP14 + numberInvoiceRP15 +
                numberInvoiceRP16 + numberInvoiceRP17 + numberInvoiceRP18 + numberInvoiceRP19 + numberInvoiceRP20 +
                numberInvoiceRP21 + numberInvoiceRP22 + numberInvoiceRP23 + numberInvoiceRP24 + numberInvoiceRP25 +
                numberInvoiceRP26 + numberInvoiceRP27 + numberInvoiceRP28 + numberInvoiceRP29 + numberInvoiceRP30 +
                numberInvoiceRP31 + numberInvoiceRP32 + numberInvoiceRP33 + numberInvoiceRP34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblInvoiceRPTotal).textContent = result;
        }

        function caclTotalInvoiceUSDSummary() {
            var txtInvoiceUSD1 = '<%= txtInvoiceUSD1.ClientID %>';
            var txtInvoiceUSD2 = '<%= txtInvoiceUSD2.ClientID %>';
            var txtInvoiceUSD3 = '<%= txtInvoiceUSD3.ClientID %>';
            var txtInvoiceUSD4 = '<%= txtInvoiceUSD4.ClientID %>';
            var txtInvoiceUSD5 = '<%= txtInvoiceUSD5.ClientID %>';

            var txtInvoiceUSD6 = '<%= txtInvoiceUSD6.ClientID %>';
            var txtInvoiceUSD7 = '<%= txtInvoiceUSD7.ClientID %>';
            var txtInvoiceUSD8 = '<%= txtInvoiceUSD8.ClientID %>';
            var txtInvoiceUSD9 = '<%= txtInvoiceUSD9.ClientID %>';
            var txtInvoiceUSD10 = '<%= txtInvoiceUSD10.ClientID %>';

            var txtInvoiceUSD11 = '<%= txtInvoiceUSD11.ClientID %>';
            var txtInvoiceUSD12 = '<%= txtInvoiceUSD12.ClientID %>';
            var txtInvoiceUSD13 = '<%= txtInvoiceUSD13.ClientID %>';
            var txtInvoiceUSD14 = '<%= txtInvoiceUSD14.ClientID %>';
            var txtInvoiceUSD15 = '<%= txtInvoiceUSD15.ClientID %>';

            var txtInvoiceUSD16 = '<%= txtInvoiceUSD16.ClientID %>';
            var txtInvoiceUSD17 = '<%= txtInvoiceUSD17.ClientID %>';
            var txtInvoiceUSD18 = '<%= txtInvoiceUSD18.ClientID %>';
            var txtInvoiceUSD19 = '<%= txtInvoiceUSD19.ClientID %>';
            var txtInvoiceUSD20 = '<%= txtInvoiceUSD11.ClientID %>';

            var txtInvoiceUSD21 = '<%= txtInvoiceUSD21.ClientID %>';
            var txtInvoiceUSD22 = '<%= txtInvoiceUSD22.ClientID %>';
            var txtInvoiceUSD23 = '<%= txtInvoiceUSD23.ClientID %>';
            var txtInvoiceUSD24 = '<%= txtInvoiceUSD24.ClientID %>';
            var txtInvoiceUSD25 = '<%= txtInvoiceUSD25.ClientID %>';

            var txtInvoiceUSD26 = '<%= txtInvoiceUSD26.ClientID %>';
            var txtInvoiceUSD27 = '<%= txtInvoiceUSD27.ClientID %>';
            var txtInvoiceUSD28 = '<%= txtInvoiceUSD28.ClientID %>';
            var txtInvoiceUSD29 = '<%= txtInvoiceUSD29.ClientID %>';
            var txtInvoiceUSD30 = '<%= txtInvoiceUSD30.ClientID %>';

            var txtInvoiceUSD31 = '<%= txtInvoiceUSD31.ClientID %>';
            var txtInvoiceUSD32 = '<%= txtInvoiceUSD32.ClientID %>';
            var txtInvoiceUSD33 = '<%= txtInvoiceUSD33.ClientID %>';
            var txtInvoiceUSD34 = '<%= txtInvoiceUSD34.ClientID %>';

            var lblInvoiceUSDTotal = '<%= lblInvoiceUSDTotal.ClientID %>';

            var valInvoiceUSD1 = document.getElementById(txtInvoiceUSD1).value;
            var valInvoiceUSD2 = document.getElementById(txtInvoiceUSD2).value;
            var valInvoiceUSD3 = document.getElementById(txtInvoiceUSD3).value;
            var valInvoiceUSD4 = document.getElementById(txtInvoiceUSD4).value;
            var valInvoiceUSD5 = document.getElementById(txtInvoiceUSD5).value;

            var valInvoiceUSD6 = document.getElementById(txtInvoiceUSD6).value;
            var valInvoiceUSD7 = document.getElementById(txtInvoiceUSD7).value;
            var valInvoiceUSD8 = document.getElementById(txtInvoiceUSD8).value;
            var valInvoiceUSD9 = document.getElementById(txtInvoiceUSD9).value;
            var valInvoiceUSD10 = document.getElementById(txtInvoiceUSD10).value;

            var valInvoiceUSD11 = document.getElementById(txtInvoiceUSD11).value;
            var valInvoiceUSD12 = document.getElementById(txtInvoiceUSD12).value;
            var valInvoiceUSD13 = document.getElementById(txtInvoiceUSD13).value;
            var valInvoiceUSD14 = document.getElementById(txtInvoiceUSD14).value;
            var valInvoiceUSD15 = document.getElementById(txtInvoiceUSD15).value;

            var valInvoiceUSD16 = document.getElementById(txtInvoiceUSD16).value;
            var valInvoiceUSD17 = document.getElementById(txtInvoiceUSD17).value;
            var valInvoiceUSD18 = document.getElementById(txtInvoiceUSD18).value;
            var valInvoiceUSD19 = document.getElementById(txtInvoiceUSD19).value;
            var valInvoiceUSD20 = document.getElementById(txtInvoiceUSD20).value;

            var valInvoiceUSD21 = document.getElementById(txtInvoiceUSD21).value;
            var valInvoiceUSD22 = document.getElementById(txtInvoiceUSD22).value;
            var valInvoiceUSD23 = document.getElementById(txtInvoiceUSD23).value;
            var valInvoiceUSD24 = document.getElementById(txtInvoiceUSD24).value;
            var valInvoiceUSD25 = document.getElementById(txtInvoiceUSD25).value;

            var valInvoiceUSD26 = document.getElementById(txtInvoiceUSD26).value;
            var valInvoiceUSD27 = document.getElementById(txtInvoiceUSD27).value;
            var valInvoiceUSD28 = document.getElementById(txtInvoiceUSD28).value;
            var valInvoiceUSD29 = document.getElementById(txtInvoiceUSD29).value;
            var valInvoiceUSD30 = document.getElementById(txtInvoiceUSD30).value;

            var valInvoiceUSD31 = document.getElementById(txtInvoiceUSD31).value;
            var valInvoiceUSD32 = document.getElementById(txtInvoiceUSD32).value;
            var valInvoiceUSD33 = document.getElementById(txtInvoiceUSD33).value;
            var valInvoiceUSD34 = document.getElementById(txtInvoiceUSD34).value;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberInvoiceUSD1 = parseFloat(valInvoiceUSD1.replace(",", "")) || 0;
            var numberInvoiceUSD2 = parseFloat(valInvoiceUSD2.replace(",", "")) || 0;
            var numberInvoiceUSD3 = parseFloat(valInvoiceUSD3.replace(",", "")) || 0;
            var numberInvoiceUSD4 = parseFloat(valInvoiceUSD4.replace(",", "")) || 0;
            var numberInvoiceUSD5 = parseFloat(valInvoiceUSD5.replace(",", "")) || 0;

            var numberInvoiceUSD6 = parseFloat(valInvoiceUSD6.replace(",", "")) || 0;
            var numberInvoiceUSD7 = parseFloat(valInvoiceUSD7.replace(",", "")) || 0;
            var numberInvoiceUSD8 = parseFloat(valInvoiceUSD8.replace(",", "")) || 0;
            var numberInvoiceUSD9 = parseFloat(valInvoiceUSD9.replace(",", "")) || 0;
            var numberInvoiceUSD10 = parseFloat(valInvoiceUSD10.replace(",", "")) || 0;

            var numberInvoiceUSD11 = parseFloat(valInvoiceUSD11.replace(",", "")) || 0;
            var numberInvoiceUSD12 = parseFloat(valInvoiceUSD12.replace(",", "")) || 0;
            var numberInvoiceUSD13 = parseFloat(valInvoiceUSD13.replace(",", "")) || 0;
            var numberInvoiceUSD14 = parseFloat(valInvoiceUSD14.replace(",", "")) || 0;
            var numberInvoiceUSD15 = parseFloat(valInvoiceUSD15.replace(",", "")) || 0;

            var numberInvoiceUSD16 = parseFloat(valInvoiceUSD16.replace(",", "")) || 0;
            var numberInvoiceUSD17 = parseFloat(valInvoiceUSD17.replace(",", "")) || 0;
            var numberInvoiceUSD18 = parseFloat(valInvoiceUSD18.replace(",", "")) || 0;
            var numberInvoiceUSD19 = parseFloat(valInvoiceUSD19.replace(",", "")) || 0;
            var numberInvoiceUSD20 = parseFloat(valInvoiceUSD20.replace(",", "")) || 0;

            var numberInvoiceUSD21 = parseFloat(valInvoiceUSD21.replace(",", "")) || 0;
            var numberInvoiceUSD22 = parseFloat(valInvoiceUSD22.replace(",", "")) || 0;
            var numberInvoiceUSD23 = parseFloat(valInvoiceUSD23.replace(",", "")) || 0;
            var numberInvoiceUSD24 = parseFloat(valInvoiceUSD24.replace(",", "")) || 0;
            var numberInvoiceUSD25 = parseFloat(valInvoiceUSD25.replace(",", "")) || 0;

            var numberInvoiceUSD26 = parseFloat(valInvoiceUSD26.replace(",", "")) || 0;
            var numberInvoiceUSD27 = parseFloat(valInvoiceUSD27.replace(",", "")) || 0;
            var numberInvoiceUSD28 = parseFloat(valInvoiceUSD28.replace(",", "")) || 0;
            var numberInvoiceUSD29 = parseFloat(valInvoiceUSD29.replace(",", "")) || 0;
            var numberInvoiceUSD30 = parseFloat(valInvoiceUSD30.replace(",", "")) || 0;

            var numberInvoiceUSD31 = parseFloat(valInvoiceUSD31.replace(",", "")) || 0;
            var numberInvoiceUSD32 = parseFloat(valInvoiceUSD32.replace(",", "")) || 0;
            var numberInvoiceUSD33 = parseFloat(valInvoiceUSD33.replace(",", "")) || 0;
            var numberInvoiceUSD34 = parseFloat(valInvoiceUSD34.replace(",", "")) || 0;

            var total = numberInvoiceUSD1 + numberInvoiceUSD2 + numberInvoiceUSD3 + numberInvoiceUSD4 + numberInvoiceUSD5 +
                numberInvoiceUSD6 + numberInvoiceUSD7 + numberInvoiceUSD8 + numberInvoiceUSD9 + numberInvoiceUSD10 +
                numberInvoiceUSD11 + numberInvoiceUSD12 + numberInvoiceUSD13 + numberInvoiceUSD14 + numberInvoiceUSD15 +
                numberInvoiceUSD16 + numberInvoiceUSD17 + numberInvoiceUSD18 + numberInvoiceUSD19 + numberInvoiceUSD20 +
                numberInvoiceUSD21 + numberInvoiceUSD22 + numberInvoiceUSD23 + numberInvoiceUSD24 + numberInvoiceUSD25 +
                numberInvoiceUSD26 + numberInvoiceUSD27 + numberInvoiceUSD28 + numberInvoiceUSD29 + numberInvoiceUSD30 +
                numberInvoiceUSD31 + numberInvoiceUSD32 + numberInvoiceUSD33 + numberInvoiceUSD34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblInvoiceUSDTotal).textContent = result;
        }

        function caclTotalIncomeIDRSummary() {
            var lblIncomeRP1 = '<%= lblIncomeRP1.ClientID %>';
            var lblIncomeRP2 = '<%= lblIncomeRP2.ClientID %>';
            var lblIncomeRP3 = '<%= lblIncomeRP3.ClientID %>';
            var lblIncomeRP4 = '<%= lblIncomeRP4.ClientID %>';
            var lblIncomeRP5 = '<%= lblIncomeRP5.ClientID %>';

            var lblIncomeRP6 = '<%= lblIncomeRP6.ClientID %>';
            var lblIncomeRP7 = '<%= lblIncomeRP7.ClientID %>';
            var lblIncomeRP8 = '<%= lblIncomeRP8.ClientID %>';
            var lblIncomeRP9 = '<%= lblIncomeRP9.ClientID %>';
            var lblIncomeRP10 = '<%= lblIncomeRP10.ClientID %>';

            var lblIncomeRP11 = '<%= lblIncomeRP11.ClientID %>';
            var lblIncomeRP12 = '<%= lblIncomeRP12.ClientID %>';
            var lblIncomeRP13 = '<%= lblIncomeRP13.ClientID %>';
            var lblIncomeRP14 = '<%= lblIncomeRP14.ClientID %>';
            var lblIncomeRP15 = '<%= lblIncomeRP15.ClientID %>';

            var lblIncomeRP16 = '<%= lblIncomeRP16.ClientID %>';
            var lblIncomeRP17 = '<%= lblIncomeRP17.ClientID %>';
            var lblIncomeRP18 = '<%= lblIncomeRP18.ClientID %>';
            var lblIncomeRP19 = '<%= lblIncomeRP19.ClientID %>';
            var lblIncomeRP20 = '<%= lblIncomeRP11.ClientID %>';

            var lblIncomeRP21 = '<%= lblIncomeRP21.ClientID %>';
            var lblIncomeRP22 = '<%= lblIncomeRP22.ClientID %>';
            var lblIncomeRP23 = '<%= lblIncomeRP23.ClientID %>';
            var lblIncomeRP24 = '<%= lblIncomeRP24.ClientID %>';
            var lblIncomeRP25 = '<%= lblIncomeRP25.ClientID %>';

            var lblIncomeRP26 = '<%= lblIncomeRP26.ClientID %>';
            var lblIncomeRP27 = '<%= lblIncomeRP27.ClientID %>';
            var lblIncomeRP28 = '<%= lblIncomeRP28.ClientID %>';
            var lblIncomeRP29 = '<%= lblIncomeRP29.ClientID %>';
            var lblIncomeRP30 = '<%= lblIncomeRP30.ClientID %>';

            var lblIncomeRP31 = '<%= lblIncomeRP31.ClientID %>';
            var lblIncomeRP32 = '<%= lblIncomeRP32.ClientID %>';
            var lblIncomeRP33 = '<%= lblIncomeRP33.ClientID %>';
            var lblIncomeRP34 = '<%= lblIncomeRP34.ClientID %>';
            var lblIncomeIDRTotal = '<%= lblIncomeIDRTotal.ClientID %>';
            var valIncomeRP1 = document.getElementById(lblIncomeRP1).innerText;
            var valIncomeRP2 = document.getElementById(lblIncomeRP2).innerText;
            var valIncomeRP3 = document.getElementById(lblIncomeRP3).innerText;
            var valIncomeRP4 = document.getElementById(lblIncomeRP4).innerText;
            var valIncomeRP5 = document.getElementById(lblIncomeRP5).innerText;

            var valIncomeRP6 = document.getElementById(lblIncomeRP6).innerText;
            var valIncomeRP7 = document.getElementById(lblIncomeRP7).innerText;
            var valIncomeRP8 = document.getElementById(lblIncomeRP8).innerText;
            var valIncomeRP9 = document.getElementById(lblIncomeRP9).innerText;
            var valIncomeRP10 = document.getElementById(lblIncomeRP10).innerText;

            var valIncomeRP11 = document.getElementById(lblIncomeRP11).innerText;
            var valIncomeRP12 = document.getElementById(lblIncomeRP12).innerText;
            var valIncomeRP13 = document.getElementById(lblIncomeRP13).innerText;
            var valIncomeRP14 = document.getElementById(lblIncomeRP14).innerText;
            var valIncomeRP15 = document.getElementById(lblIncomeRP15).innerText;

            var valIncomeRP16 = document.getElementById(lblIncomeRP16).innerText;
            var valIncomeRP17 = document.getElementById(lblIncomeRP17).innerText;
            var valIncomeRP18 = document.getElementById(lblIncomeRP18).innerText;
            var valIncomeRP19 = document.getElementById(lblIncomeRP19).innerText;
            var valIncomeRP20 = document.getElementById(lblIncomeRP20).innerText;

            var valIncomeRP21 = document.getElementById(lblIncomeRP21).innerText;
            var valIncomeRP22 = document.getElementById(lblIncomeRP22).innerText;
            var valIncomeRP23 = document.getElementById(lblIncomeRP23).innerText;
            var valIncomeRP24 = document.getElementById(lblIncomeRP24).innerText;
            var valIncomeRP25 = document.getElementById(lblIncomeRP25).innerText;

            var valIncomeRP26 = document.getElementById(lblIncomeRP26).innerText;
            var valIncomeRP27 = document.getElementById(lblIncomeRP27).innerText;
            var valIncomeRP28 = document.getElementById(lblIncomeRP28).innerText;
            var valIncomeRP29 = document.getElementById(lblIncomeRP29).innerText;
            var valIncomeRP30 = document.getElementById(lblIncomeRP30).innerText;

            var valIncomeRP31 = document.getElementById(lblIncomeRP31).innerText;
            var valIncomeRP32 = document.getElementById(lblIncomeRP32).innerText;
            var valIncomeRP33 = document.getElementById(lblIncomeRP33).innerText;
            var valIncomeRP34 = document.getElementById(lblIncomeRP34).innerText;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberIncomeRP1 = parseFloat(valIncomeRP1.replace(",", "")) || 0;
            var numberIncomeRP2 = parseFloat(valIncomeRP2.replace(",", "")) || 0;
            var numberIncomeRP3 = parseFloat(valIncomeRP3.replace(",", "")) || 0;
            var numberIncomeRP4 = parseFloat(valIncomeRP4.replace(",", "")) || 0;
            var numberIncomeRP5 = parseFloat(valIncomeRP5.replace(",", "")) || 0;

            var numberIncomeRP6 = parseFloat(valIncomeRP6.replace(",", "")) || 0;
            var numberIncomeRP7 = parseFloat(valIncomeRP7.replace(",", "")) || 0;
            var numberIncomeRP8 = parseFloat(valIncomeRP8.replace(",", "")) || 0;
            var numberIncomeRP9 = parseFloat(valIncomeRP9.replace(",", "")) || 0;
            var numberIncomeRP10 = parseFloat(valIncomeRP10.replace(",", "")) || 0;

            var numberIncomeRP11 = parseFloat(valIncomeRP11.replace(",", "")) || 0;
            var numberIncomeRP12 = parseFloat(valIncomeRP12.replace(",", "")) || 0;
            var numberIncomeRP13 = parseFloat(valIncomeRP13.replace(",", "")) || 0;
            var numberIncomeRP14 = parseFloat(valIncomeRP14.replace(",", "")) || 0;
            var numberIncomeRP15 = parseFloat(valIncomeRP15.replace(",", "")) || 0;

            var numberIncomeRP16 = parseFloat(valIncomeRP16.replace(",", "")) || 0;
            var numberIncomeRP17 = parseFloat(valIncomeRP17.replace(",", "")) || 0;
            var numberIncomeRP18 = parseFloat(valIncomeRP18.replace(",", "")) || 0;
            var numberIncomeRP19 = parseFloat(valIncomeRP19.replace(",", "")) || 0;
            var numberIncomeRP20 = parseFloat(valIncomeRP20.replace(",", "")) || 0;

            var numberIncomeRP21 = parseFloat(valIncomeRP21.replace(",", "")) || 0;
            var numberIncomeRP22 = parseFloat(valIncomeRP22.replace(",", "")) || 0;
            var numberIncomeRP23 = parseFloat(valIncomeRP23.replace(",", "")) || 0;
            var numberIncomeRP24 = parseFloat(valIncomeRP24.replace(",", "")) || 0;
            var numberIncomeRP25 = parseFloat(valIncomeRP25.replace(",", "")) || 0;

            var numberIncomeRP26 = parseFloat(valIncomeRP26.replace(",", "")) || 0;
            var numberIncomeRP27 = parseFloat(valIncomeRP27.replace(",", "")) || 0;
            var numberIncomeRP28 = parseFloat(valIncomeRP28.replace(",", "")) || 0;
            var numberIncomeRP29 = parseFloat(valIncomeRP29.replace(",", "")) || 0;
            var numberIncomeRP30 = parseFloat(valIncomeRP30.replace(",", "")) || 0;

            var numberIncomeRP31 = parseFloat(valIncomeRP31.replace(",", "")) || 0;
            var numberIncomeRP32 = parseFloat(valIncomeRP32.replace(",", "")) || 0;
            var numberIncomeRP33 = parseFloat(valIncomeRP33.replace(",", "")) || 0;
            var numberIncomeRP34 = parseFloat(valIncomeRP34.replace(",", "")) || 0;

            var total = numberIncomeRP1 + numberIncomeRP2 + numberIncomeRP3 + numberIncomeRP4 + numberIncomeRP5 +
                numberIncomeRP6 + numberIncomeRP7 + numberIncomeRP8 + numberIncomeRP9 + numberIncomeRP10 +
                numberIncomeRP11 + numberIncomeRP12 + numberIncomeRP13 + numberIncomeRP14 + numberIncomeRP15 +
                numberIncomeRP16 + numberIncomeRP17 + numberIncomeRP18 + numberIncomeRP19 + numberIncomeRP20 +
                numberIncomeRP21 + numberIncomeRP22 + numberIncomeRP23 + numberIncomeRP24 + numberIncomeRP25 +
                numberIncomeRP26 + numberIncomeRP27 + numberIncomeRP28 + numberIncomeRP29 + numberIncomeRP30 +
                numberIncomeRP31 + numberIncomeRP32 + numberIncomeRP33 + numberIncomeRP34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeIDRTotal).textContent = result;
        }

        function caclTotalIncomeUSDSummary() {
            var lblIncomeUSD1 = '<%= lblIncomeUSD1.ClientID %>';
            var lblIncomeUSD2 = '<%= lblIncomeUSD2.ClientID %>';
            var lblIncomeUSD3 = '<%= lblIncomeUSD3.ClientID %>';
            var lblIncomeUSD4 = '<%= lblIncomeUSD4.ClientID %>';
            var lblIncomeUSD5 = '<%= lblIncomeUSD5.ClientID %>';

            var lblIncomeUSD6 = '<%= lblIncomeUSD6.ClientID %>';
            var lblIncomeUSD7 = '<%= lblIncomeUSD7.ClientID %>';
            var lblIncomeUSD8 = '<%= lblIncomeUSD8.ClientID %>';
            var lblIncomeUSD9 = '<%= lblIncomeUSD9.ClientID %>';
            var lblIncomeUSD10 = '<%= lblIncomeUSD10.ClientID %>';

            var lblIncomeUSD11 = '<%= lblIncomeUSD11.ClientID %>';
            var lblIncomeUSD12 = '<%= lblIncomeUSD12.ClientID %>';
            var lblIncomeUSD13 = '<%= lblIncomeUSD13.ClientID %>';
            var lblIncomeUSD14 = '<%= lblIncomeUSD14.ClientID %>';
            var lblIncomeUSD15 = '<%= lblIncomeUSD15.ClientID %>';

            var lblIncomeUSD16 = '<%= lblIncomeUSD16.ClientID %>';
            var lblIncomeUSD17 = '<%= lblIncomeUSD17.ClientID %>';
            var lblIncomeUSD18 = '<%= lblIncomeUSD18.ClientID %>';
            var lblIncomeUSD19 = '<%= lblIncomeUSD19.ClientID %>';
            var lblIncomeUSD20 = '<%= lblIncomeUSD11.ClientID %>';

            var lblIncomeUSD21 = '<%= lblIncomeUSD21.ClientID %>';
            var lblIncomeUSD22 = '<%= lblIncomeUSD22.ClientID %>';
            var lblIncomeUSD23 = '<%= lblIncomeUSD23.ClientID %>';
            var lblIncomeUSD24 = '<%= lblIncomeUSD24.ClientID %>';
            var lblIncomeUSD25 = '<%= lblIncomeUSD25.ClientID %>';

            var lblIncomeUSD26 = '<%= lblIncomeUSD26.ClientID %>';
            var lblIncomeUSD27 = '<%= lblIncomeUSD27.ClientID %>';
            var lblIncomeUSD28 = '<%= lblIncomeUSD28.ClientID %>';
            var lblIncomeUSD29 = '<%= lblIncomeUSD29.ClientID %>';
            var lblIncomeUSD30 = '<%= lblIncomeUSD30.ClientID %>';

            var lblIncomeUSD31 = '<%= lblIncomeUSD31.ClientID %>';
            var lblIncomeUSD32 = '<%= lblIncomeUSD32.ClientID %>';
            var lblIncomeUSD33 = '<%= lblIncomeUSD33.ClientID %>';
            var lblIncomeUSD34 = '<%= lblIncomeUSD34.ClientID %>';
            var lblIncomeUSDTotal = '<%= lblIncomeUSDTotal.ClientID %>';
            var valIncomeUSD1 = document.getElementById(lblIncomeUSD1).innerText;
            var valIncomeUSD2 = document.getElementById(lblIncomeUSD2).innerText;
            var valIncomeUSD3 = document.getElementById(lblIncomeUSD3).innerText;
            var valIncomeUSD4 = document.getElementById(lblIncomeUSD4).innerText;
            var valIncomeUSD5 = document.getElementById(lblIncomeUSD5).innerText;

            var valIncomeUSD6 = document.getElementById(lblIncomeUSD6).innerText;
            var valIncomeUSD7 = document.getElementById(lblIncomeUSD7).innerText;
            var valIncomeUSD8 = document.getElementById(lblIncomeUSD8).innerText;
            var valIncomeUSD9 = document.getElementById(lblIncomeUSD9).innerText;
            var valIncomeUSD10 = document.getElementById(lblIncomeUSD10).innerText;

            var valIncomeUSD11 = document.getElementById(lblIncomeUSD11).innerText;
            var valIncomeUSD12 = document.getElementById(lblIncomeUSD12).innerText;
            var valIncomeUSD13 = document.getElementById(lblIncomeUSD13).innerText;
            var valIncomeUSD14 = document.getElementById(lblIncomeUSD14).innerText;
            var valIncomeUSD15 = document.getElementById(lblIncomeUSD15).innerText;

            var valIncomeUSD16 = document.getElementById(lblIncomeUSD16).innerText;
            var valIncomeUSD17 = document.getElementById(lblIncomeUSD17).innerText;
            var valIncomeUSD18 = document.getElementById(lblIncomeUSD18).innerText;
            var valIncomeUSD19 = document.getElementById(lblIncomeUSD19).innerText;
            var valIncomeUSD20 = document.getElementById(lblIncomeUSD20).innerText;

            var valIncomeUSD21 = document.getElementById(lblIncomeUSD21).innerText;
            var valIncomeUSD22 = document.getElementById(lblIncomeUSD22).innerText;
            var valIncomeUSD23 = document.getElementById(lblIncomeUSD23).innerText;
            var valIncomeUSD24 = document.getElementById(lblIncomeUSD24).innerText;
            var valIncomeUSD25 = document.getElementById(lblIncomeUSD25).innerText;

            var valIncomeUSD26 = document.getElementById(lblIncomeUSD26).innerText;
            var valIncomeUSD27 = document.getElementById(lblIncomeUSD27).innerText;
            var valIncomeUSD28 = document.getElementById(lblIncomeUSD28).innerText;
            var valIncomeUSD29 = document.getElementById(lblIncomeUSD29).innerText;
            var valIncomeUSD30 = document.getElementById(lblIncomeUSD30).innerText;

            var valIncomeUSD31 = document.getElementById(lblIncomeUSD31).innerText;
            var valIncomeUSD32 = document.getElementById(lblIncomeUSD32).innerText;
            var valIncomeUSD33 = document.getElementById(lblIncomeUSD33).innerText;
            var valIncomeUSD34 = document.getElementById(lblIncomeUSD34).innerText;

            // Convert string inputs to floats (fallback to 0 if blank/invalid)
            var numberIncomeUSD1 = parseFloat(valIncomeUSD1.replace(",", "")) || 0;
            var numberIncomeUSD2 = parseFloat(valIncomeUSD2.replace(",", "")) || 0;
            var numberIncomeUSD3 = parseFloat(valIncomeUSD3.replace(",", "")) || 0;
            var numberIncomeUSD4 = parseFloat(valIncomeUSD4.replace(",", "")) || 0;
            var numberIncomeUSD5 = parseFloat(valIncomeUSD5.replace(",", "")) || 0;

            var numberIncomeUSD6 = parseFloat(valIncomeUSD6.replace(",", "")) || 0;
            var numberIncomeUSD7 = parseFloat(valIncomeUSD7.replace(",", "")) || 0;
            var numberIncomeUSD8 = parseFloat(valIncomeUSD8.replace(",", "")) || 0;
            var numberIncomeUSD9 = parseFloat(valIncomeUSD9.replace(",", "")) || 0;
            var numberIncomeUSD10 = parseFloat(valIncomeUSD10.replace(",", "")) || 0;

            var numberIncomeUSD11 = parseFloat(valIncomeUSD11.replace(",", "")) || 0;
            var numberIncomeUSD12 = parseFloat(valIncomeUSD12.replace(",", "")) || 0;
            var numberIncomeUSD13 = parseFloat(valIncomeUSD13.replace(",", "")) || 0;
            var numberIncomeUSD14 = parseFloat(valIncomeUSD14.replace(",", "")) || 0;
            var numberIncomeUSD15 = parseFloat(valIncomeUSD15.replace(",", "")) || 0;

            var numberIncomeUSD16 = parseFloat(valIncomeUSD16.replace(",", "")) || 0;
            var numberIncomeUSD17 = parseFloat(valIncomeUSD17.replace(",", "")) || 0;
            var numberIncomeUSD18 = parseFloat(valIncomeUSD18.replace(",", "")) || 0;
            var numberIncomeUSD19 = parseFloat(valIncomeUSD19.replace(",", "")) || 0;
            var numberIncomeUSD20 = parseFloat(valIncomeUSD20.replace(",", "")) || 0;

            var numberIncomeUSD21 = parseFloat(valIncomeUSD21.replace(",", "")) || 0;
            var numberIncomeUSD22 = parseFloat(valIncomeUSD22.replace(",", "")) || 0;
            var numberIncomeUSD23 = parseFloat(valIncomeUSD23.replace(",", "")) || 0;
            var numberIncomeUSD24 = parseFloat(valIncomeUSD24.replace(",", "")) || 0;
            var numberIncomeUSD25 = parseFloat(valIncomeUSD25.replace(",", "")) || 0;

            var numberIncomeUSD26 = parseFloat(valIncomeUSD26.replace(",", "")) || 0;
            var numberIncomeUSD27 = parseFloat(valIncomeUSD27.replace(",", "")) || 0;
            var numberIncomeUSD28 = parseFloat(valIncomeUSD28.replace(",", "")) || 0;
            var numberIncomeUSD29 = parseFloat(valIncomeUSD29.replace(",", "")) || 0;
            var numberIncomeUSD30 = parseFloat(valIncomeUSD30.replace(",", "")) || 0;

            var numberIncomeUSD31 = parseFloat(valIncomeUSD31.replace(",", "")) || 0;
            var numberIncomeUSD32 = parseFloat(valIncomeUSD32.replace(",", "")) || 0;
            var numberIncomeUSD33 = parseFloat(valIncomeUSD33.replace(",", "")) || 0;
            var numberIncomeUSD34 = parseFloat(valIncomeUSD34.replace(",", "")) || 0;

            var total = numberIncomeUSD1 + numberIncomeUSD2 + numberIncomeUSD3 + numberIncomeUSD4 + numberIncomeUSD5 +
                numberIncomeUSD6 + numberIncomeUSD7 + numberIncomeUSD8 + numberIncomeUSD9 + numberIncomeUSD10 +
                numberIncomeUSD11 + numberIncomeUSD12 + numberIncomeUSD13 + numberIncomeUSD14 + numberIncomeUSD15 +
                numberIncomeUSD16 + numberIncomeUSD17 + numberIncomeUSD18 + numberIncomeUSD19 + numberIncomeUSD20 +
                numberIncomeUSD21 + numberIncomeUSD22 + numberIncomeUSD23 + numberIncomeUSD24 + numberIncomeUSD25 +
                numberIncomeUSD26 + numberIncomeUSD27 + numberIncomeUSD28 + numberIncomeUSD29 + numberIncomeUSD30 +
                numberIncomeUSD31 + numberIncomeUSD32 + numberIncomeUSD33 + numberIncomeUSD34;

            var result = total.toLocaleString('en-US');

            document.getElementById(lblIncomeUSDTotal).textContent = result;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Content Wrapper. Contains page content -->
    <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1 class="m-0">Document EMKL</h1>
                    </div>
                </div>
            </div>
        </div>
        <!-- /.content-header -->
        <!-- Main content -->
        <section class="content">
            <div class="container-fluid">
                <!-- SELECT2 EXAMPLE -->
                <div class="card card-default">
                    <div class="card-header">
                        <h3 class="card-title">Document EMKL Information</h3>
                    </div>
                    <!-- /.card-header -->
                    <div class="card-body">
                        <div class="alert alert-danger alert-dismissible" id="pnlAlert" runat="server" visible="false">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                            <h5><i class="icon fas fa-ban"></i>Alert!</h5>
                            <asp:Label runat="server" ID="lblAlert"></asp:Label>
                        </div>
                        <div class="alert alert-warning alert-dismissible" id="pnlWarning" runat="server" visible="false">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
                            <h5><i class="icon fas fa-exclamation-triangle"></i>Warning!</h5>
                            <asp:Label runat="server" ID="lblWarning"></asp:Label>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblOrderCode">Order Code</label><br />
                                    <asp:Label ID="lblOrderCode" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblOrderDate">Order Date</label><br />
                                    <asp:Label ID="lblOrderDate" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblCustomerFrom">Customer Order</label><br />
                                    <asp:Label ID="lblCustomerFrom" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblNameCustomerPartners">Name Customer Partners</label><br />
                                    <asp:Label ID="lblNameCustomerPartners" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblShip">Ship</label><br />
                                    <asp:Label ID="lblShip" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblCustomerTo">Customer To</label><br />
                                    <asp:Label ID="lblCustomerTo" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblTrack">Track</label><br />
                                    <asp:Label ID="lblTrack" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblReceivedDocumentDate">Received Document Date</label><br />
                                    <asp:Label ID="lblReceivedDocumentDate" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblETAShip">ETA Ship</label><br />
                                    <asp:Label ID="lblETAShip" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <br />
                                    <label for="lblDateMessagerReport">Date Messager Report</label>
                                    <asp:Label ID="lblDateMessagerReport" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblEmployee">Mesenger</label><br />
                                    <asp:Label ID="lblEmployee" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblContainerType">Container Type</label><br />
                                    <asp:Label ID="lblContainerType" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblAJUNo">AJU No.</label><br />
                                    <asp:Label ID="lblAJUNo" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblItem">Item</label><br />
                                    <asp:Label ID="lblItem" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblBLNo">B/L No.</label><br />
                                    <asp:Label ID="lblBLNo" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblInvoiceNo">Invoice No.</label><br />
                                    <asp:Label ID="lblInvoiceNo" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lblDescription">Description</label><br />
                                    <asp:Label ID="lblDescription" Width="400px" runat="server" Height="18px"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="txtInvoiceNo">Faktur Pajak No</label>
                                    <asp:TextBox ID="txtInvoiceNo" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="txtDateOutFinish">Tanggal Selesai Pengeluaran</label>
                                    <div class="input-group date" id="DateOutCompleted" data-target-input="nearest">
                                        <asp:TextBox runat="server" ID="txtDateOutCompleted" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                        <div class="input-group-append" data-target="#DateOutCompleted" data-toggle="datetimepicker">
                                            <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="txtDateReceivedDoc">Tanggal Terima</label>
                                    <div class="input-group date" id="DateReceivedDoc" data-target-input="nearest">
                                        <asp:TextBox runat="server" ID="txtDateReceivedDoc" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                        <div class="input-group-append" data-target="#DateReceivedDoc" data-toggle="datetimepicker">
                                            <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="txtDateReportDO">Tanggal Laporan DO</label>
                                    <div class="input-group date" id="DateReportDO" data-target-input="nearest">
                                        <asp:TextBox runat="server" ID="txtDateReportDO" CssClass="form-control" data-target="#datePicker"></asp:TextBox>
                                        <div class="input-group-append" data-target="#DateReportDO" data-toggle="datetimepicker">
                                            <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="txtLocation">Location</label>
                                    <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="ddlStaffBeaCukai">Staff Pelaksana Beacukai</label>
                                    <asp:DropDownList ID="ddlStaffBeaCukai" CssClass="form-control select2" runat="server" Style="width: 100%;"></asp:DropDownList>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="UploadEIR">File EIR</label><br /> 
                                    <span>
                                        <asp:HyperLink ID="lnkViewFileEIR" runat="server" Target="_blank" Text="View Current File" Visible="false" /></span>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbIsDASI">DASI</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbIsDASI" CssClass="form-check-input" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbIsTaxInvoice">Faktur Pajak</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbIsTaxInvoice" CssClass="form-check-input" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbIsDebitNote">Debit Note</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbIsDebitNote" CssClass="form-check-input" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbIsDeliveryNote">Delivery Note</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbIsDeliveryNote" CssClass="form-check-input" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbisSP2">SP2</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbisSP2" CssClass="form-check-input" />
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbIsReceipt">Kuitansi</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbIsReceipt" CssClass="form-check-input" />
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="chbisDocumentReceipt">Tanda Terima Berkas</label><br />
                                    &nbsp&nbsp&nbsp&nbsp&nbsp<asp:CheckBox runat="server" ID="chbisDocumentReceipt" CssClass="form-check-input" />
                                </div>
                            </div>
                        </div>
                        <!-- /.row -->
                        <div class="card-header">
                            <h3 class="card-title">Container Details</h3>
                        </div>
                        <div class="container-fluid h-100" style="margin-top: 20px">
                            <div class="card-body table-responsive p-0" style="width: auto;">
                                <asp:Repeater runat="server" ID="rptData">
                                    <HeaderTemplate>
                                        <table id="datatable" class="table table-striped table-bordered" onitemdatabound="rptData_ItemDataBound">
                                            <thead>
                                                <tr>
                                                    <th>No</th>
                                                    <th>Destination</th>
                                                    <th>Type</th>
                                                    <th>Container No.</th>
                                                    <th>Trucking Price</th>
                                                    <th>Trucking EMKL Price</th>
                                                    <th>Custom EMKL Price</th>
                                                    <th>Behandle EMKL Price</th>
                                                </tr>
                                            </thead>

                                            <tbody>
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        <tr>
                                            <asp:HiddenField ID="hdnDestination" runat="server" Value='<%# Eval("Fk_Destination") %>' />
                                            <td>
                                                <asp:Label ID="lblNo" Text='<%# Eval("No") %>' runat="server"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblDestination" runat="server" Height="18px"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblType" Text='<%# Eval("Type") %>' runat="server" Height="18px"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblContainerNo" Text='<%# Eval("Container_No") %>' runat="server" Height="18px"></asp:Label></td>
                                            <td class="text-right">
                                                <asp:Label ID="lblTruckingPrice" Text='<%# String.Format("{0, 0:n0}", Eval("Trucking_Price")) %>' runat="server" Height="18px"></asp:Label></td>
                                            <td class="text-right">
                                                <asp:Label ID="lblTruckingEMKLPrice" Text='<%# String.Format("{0, 0:n0}", Eval("TruckingEMKL_Price")) %>' runat="server" Height="18px"></asp:Label></td>
                                            <td class="text-right">
                                                <asp:Label ID="lblCustomEMKLPrice" Text='<%# String.Format("{0, 0:n0}", Eval("CustomEMKL_Price")) %>' runat="server" Height="18px"></asp:Label></td>
                                            <td class="text-right">
                                                <asp:Label ID="lblBehandleEMKLPrice" Text='<%# String.Format("{0, 0:n0}", Eval("BehandleEMKL_Price")) %>' runat="server" Height="18px"></asp:Label></td>
                                        </tr>
                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </tbody>
                                         <tr class="text-right">
                                             <td colspan="4"><strong>Total:</strong></td>
                                             <td>
                                                 <asp:Label ID="lblTotalTruckingPrice" runat="server" />
                                             </td>
                                             <td>
                                                 <asp:Label ID="lblTotalTruckingEMKLPrice" runat="server" />
                                             </td>
                                             <td>
                                                 <asp:Label ID="lblTotalCustomEMKLPrice" runat="server" />
                                             </td>
                                             <td>
                                                 <asp:Label ID="lblTotalBehandleEMKLPrice" runat="server" />
                                             </td>
                                         </tr>
                                        </table>
                                    </FooterTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                        <div class="card-header" style="margin-top: 20px">
                            <h3 class="card-title">Fee Details</h3>
                        </div>
                        <div class="container-fluid h-100" style="margin-top: 20px">
                            <div class="card-body table-responsive p-0" style="width: auto;">
                                <table class="table table-striped table-bordered" id="datatableDetail">
                                    <thead>
                                        <tr class="text-center table-bordered">
                                            <th colspan="2"></th>
                                            <th colspan="2">HPI</th>
                                            <th colspan="2">Invoice</th>
                                            <th colspan="2">Pendapatan</th>
                                        </tr>
                                        <tr class="text-center">
                                            <td><b>No</b></td>
                                            <td><b>Keterangan</b></td>
                                            <td><b>RP</b></td>
                                            <td><b>USD</b></td>
                                            <td><b>RP</b></td>
                                            <td><b>USD</b></td>
                                            <td><b>RP</b></td>
                                            <td><b>USD</b></td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="text-center">1</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName1" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName1">THC, DOC, ADM </asp:Label></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP1" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcIDRSummary1();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD1" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcUSDSummary1();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP1" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcIDRSummary1();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD1" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcUSDSummary1();"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP1" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD1" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">2</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName2" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName2">FREIGHT </asp:Label>
                                                <asp:TextBox ID="txtDescription2" runat="server" CssClass="form-control" MaxLength="250" TextMode="MultiLine"></asp:TextBox>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP2" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcIDRSummary2();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD2" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcUSDSummary2();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP2" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcIDRSummary2();"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD2" runat="server" CssClass="form-control text-right" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20" oninput="calcUSDSummary2();"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP2" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD2" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">3</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName3" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName3">DEMURAGE </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP3" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary3();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD3" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary3();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP3" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary3();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD3" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary3();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP3" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD3" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">4</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName4" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName4">REPAIR </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP4" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary4();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD4" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary4();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP4" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary4();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD4" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary4();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP4" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD4" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">5</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName5" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName5">PENUMPUKAN </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP5" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary5();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD5" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary5();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP5" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary5();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD5" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary5();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP5" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD5" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">6</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName6" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName6">GERAKAN</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP6" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary6();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD6" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary6();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP6" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary6();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD6" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary6();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP6" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD6" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">7</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName7" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName7">IMBALAN JASA KARANTINA </asp:Label></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP7" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary7();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD7" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary7();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP7" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary7();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD7" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary7();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP7" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD7" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">8</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName8" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName8">BONGKAR </asp:Label></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP8" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary8();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD8" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary8();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP8" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary8();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD8" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary8();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP8" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD8" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">9</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName9" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName9">CLEANING </asp:Label></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP9" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary9();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD9" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary9();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP9" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary9();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD9" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary9();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP9" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD9" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">10</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName10" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName10">LIFT OFF </asp:Label>
                                                <asp:TextBox runat="server" ID="txtDescription10" CssClass="form-control" TextMode="MultiLine" MaxLength="250"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP10" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary10();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD10" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary10();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP10" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary10();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD10" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary10();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP10" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD10" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">11</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName11" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName11">BURUH BONGKAR </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP11" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary11();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD11" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary11();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP11" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary11();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD11" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary11();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP11" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD11" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">12</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName12" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName12">CUSTOM </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP12" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary12();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD12" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary12();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP12" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary12();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD12" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary12();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP12" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD12" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">13</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName13" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName13">PIB </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP13" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary13();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD13" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary13();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP13" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary13();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD13" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary13();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP13" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD13" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">14</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName14" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName14">PNBP </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP14" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary14();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD14" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary14();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP14" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary14();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD14" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary14();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP14" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD14" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">15</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName15" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName15">ESLA GUDANG </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP15" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary15();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD15" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary15();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP15" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary15();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD15" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary15();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP15" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD15" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">16</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName16" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName16">JALUR MERAH </asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP16" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary16();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD16" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary16();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP16" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary16();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD16" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary16();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP16" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD16" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">17</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName17" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName17">PENGURUSAN + PEMERIKSA KARANTINA</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP17" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary17();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD17" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary17();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP17" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary17();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD17" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary17();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP17" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD17" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">18</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName18" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName18">ADM DOC</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP18" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary18();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD18" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary18();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP18" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary18();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD18" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary18();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP18" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD18" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">19</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName19" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName19">TRUCKING</asp:Label>
                                                <asp:TextBox runat="server" ID="txtDescription19" CssClass="form-control" TextMode="MultiLine" MaxLength="250"></asp:TextBox>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP19" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary19();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD19" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary19();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP19" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary19();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD19" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary19();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP19" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD19" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">20</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName20" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName20">ANGSUR</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP20" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary20();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD20" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary20();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP20" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary20();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD20" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary20();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="20"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP20" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD20" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">21</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName21" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName21">TRUCKING NGEPOK</asp:Label>
                                                <asp:TextBox runat="server" ID="txtDescription21" CssClass="form-control" MaxLength="250" TextMode="MultiLine"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP21" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary21();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="21"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD21" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary21();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="21"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP21" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary21();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="21"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD21" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary21();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="21"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP21" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD21" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">22</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName22" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName22">MUAT</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP22" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary22();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="22"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD22" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary22();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="22"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP22" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary22();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="22"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD22" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary22();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="22"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP22" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD22" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">23</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName23" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName23">JAMINAN</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP23" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary23();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="23"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD23" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary23();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="23"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP23" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary23();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="23"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD23" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary23();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="23"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP23" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD23" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">24</td>
                                            <td>
                                                <input type="checkbox" runat="server" id="chbName24" name="my-checkbox">
                                                <asp:Label runat="server" ID="lblName24">JAMINAN DEMURAGE</asp:Label>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP24" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary24();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="24"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD24" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary24();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="24"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP24" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary24();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="24"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD24" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary24();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="24"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP24" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD24" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">25</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType25" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName25" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName25" CssClass="form-control" MaxLength="250">BONGKAR</asp:TextBox>
                                                    </div>
                                                </div>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP25" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary25();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="25"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD25" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary25();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="25"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP25" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary25();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="25"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD25" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary25();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="25"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP25" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD25" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">26</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType26" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName26" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName26" CssClass="form-control" MaxLength="250">THC, DOC, ADM, DO </asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtHPIRP26" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary26();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="26"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD26" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary26();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="26"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP26" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary26();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="26"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD26" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary26();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="26"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP26" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD26" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">27</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType27" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName27" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName27" CssClass="form-control" MaxLength="250">PIB</asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP27" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary27();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="27"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD27" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary27();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="27"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP27" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary27();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="27"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD27" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary27();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="27"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP27" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD27" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">28</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType28" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName28" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName28" CssClass="form-control" MaxLength="250">CUSTOME CLEARENCE </asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP28" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary28();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="28"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD28" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary28();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="28"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP28" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary28();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="28"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD28" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary28();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="28"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP28" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD28" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">29</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType29" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName29" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName29" CssClass="form-control" MaxLength="250">PPN</asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP29" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary29();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="29"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD29" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary29();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="29"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP29" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary29();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="29"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD29" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary29();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="29"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP29" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD29" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">30</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType30" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName30" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName30" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP30" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary30();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="30"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD30" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary30();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="30"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP30" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary30();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="30"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD30" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary30();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="30"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP30" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD30" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">31</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType31" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName31" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName31" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP31" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary31();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="31"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD31" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary31();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="31"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP31" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary31();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="31"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD31" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary31();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="31"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP31" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD31" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">32</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType32" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName32" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName32" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP32" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary32();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="32"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD32" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary32();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="32"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP32" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary32();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="32"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD32" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary32();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="32"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP32" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD32" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">33</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType33" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName33" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName33" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP33" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary33();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="33"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD33" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary33();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="33"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP33" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary33();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="33"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD33" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary33();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="33"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP33" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD33" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td class="text-center">34</td>
                                            <td>
                                                <div class="row">
                                                    <div class="col-md-5">
                                                        <asp:DropDownList runat="server" ID="ddlBillType34" CssClass="form-control select2">
                                                            <asp:ListItem Value="" Selected="True">Please Select</asp:ListItem>
                                                            <asp:ListItem Value="JASA">JASA</asp:ListItem>
                                                            <asp:ListItem Value="REIMBURSE">REIMBURSE</asp:ListItem>
                                                            <asp:ListItem Value="TRUCKING">TRUCKING</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-md-1">
                                                        <input type="checkbox" runat="server" id="chbName34" name="my-checkbox" style="margin-top: 10px">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <asp:TextBox runat="server" ID="txtName34" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtHPIRP34" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary34();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="34"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtHPIUSD34" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary34();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="34"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceRP34" runat="server" CssClass="form-control text-right" oninput="calcIDRSummary34();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="34"></asp:TextBox></td>
                                            <td>
                                                <asp:TextBox ID="txtInvoiceUSD34" runat="server" CssClass="form-control text-right" oninput="calcUSDSummary34();" onkeypress='return $.common.isNumberKey(event)' onblur="return $.common.formatCurrency(this);" MaxLength="34"></asp:TextBox></td>
                                            <td>
                                                <asp:Label ID="lblIncomeRP34" runat="server" CssClass="text-right"></asp:Label></td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSD34" runat="server" CssClass="text-right"></asp:Label></td>
                                        </tr>
                                        <tr class="text-right">
                                            <td></td>
                                            <td><strong>Total Keseluruhan:</strong></td>
                                            <td>
                                                <asp:Label ID="lblHPIRPTotal" runat="server" CssClass="text-right" />
                                            </td>
                                            <td>
                                                <asp:Label ID="lblHPIUSDTotal" runat="server" CssClass="text-right" />
                                            </td>
                                            <td>
                                                <asp:Label ID="lblInvoiceIDRTotal" runat="server" CssClass="text-right" />
                                            </td>
                                            <td>
                                                <asp:Label ID="lblInvoiceUSDTotal" runat="server" CssClass="text-right" />
                                            </td>
                                            <td>
                                                <asp:Label ID="lblIncomeIDRTotal" runat="server"  CssClass="text-right"/>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblIncomeUSDTotal" runat="server" CssClass="text-right" />
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <asp:Button runat="server" ID="btnSave" Text="Save" CssClass="btn btn-primary" OnClick="btnSave_Click" Style="margin-top: 20px" />
                        <a href="documentEMKL_view" class="btn btn-secondary" style="margin-top: 20px">Back</a>
                    </div>
                </div>
                <!-- /.card -->
            </div>
        </section>
    </div>
</asp:Content>
