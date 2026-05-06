<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="20-19.aspx.cs" Inherits="Gio_2017._20_19" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Buscar Productos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <!-- DataSource con filtro -->
            <asp:SqlDataSource 
                ID="sdsListBoxProduct" 
                runat="server"
                ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=True"
                SelectCommand="SELECT ProductID, Product FROM Product WHERE Product LIKE '%' + @Product + '%' ORDER BY Product">

                <SelectParameters>
                    <asp:ControlParameter 
                        ControlID="txtProduct"
                        Name="Product"
                        PropertyName="Text"
                        Type="String" />
                </SelectParameters>

            </asp:SqlDataSource>

            <!-- Label -->
            <asp:Label runat="server" Text="Product"></asp:Label>
            <br />

            <!-- TextBox -->
            <asp:TextBox 
                ID="txtProduct" 
                runat="server">
            </asp:TextBox>

            <!-- Botón -->
            <asp:Button 
                ID="btnFilter" 
                runat="server" 
                Text="Filter" />
            <br /><br />

            <!-- ListBox -->
            <asp:ListBox 
                ID="libProduct" 
                runat="server"
                DataSourceID="sdsListBoxProduct"
                DataTextField="Product"
                DataValueField="ProductID"
                Rows="7">
            </asp:ListBox>

        </div>
    </form>
</body>
</html>