
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="20-17.aspx.cs" Inherits="Gio_2017._20_17" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Lista de Productos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <!-- Fuente de datos -->
            <asp:SqlDataSource 
                ID="sdsListBoxProduct" 
                runat="server"
                ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=True"
                SelectCommand="SELECT ProductID, Product FROM Product ORDER BY Product">
            </asp:SqlDataSource>

            <!-- Etiqueta -->
            <asp:Label 
                ID="lblProduct"
                runat="server" 
                Text="Producto:">
            </asp:Label>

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

