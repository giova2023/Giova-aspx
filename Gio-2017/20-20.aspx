<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="20-20.aspx.cs" Inherits="Gio_2017._20_20" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Productos por Categoría (Session)</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <!-- Label -->
            <asp:Label 
                ID="lblProduct"
                runat="server" 
                Text="Productos:">
            </asp:Label>

            <br /><br />

            <!-- DataSource -->
            <asp:SqlDataSource 
                ID="sdsListBoxProduct" 
                runat="server"
                ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=True"
                SelectCommand="SELECT ProductID, Product 
                               FROM Product 
                               WHERE CategoryID = @CategoryID 
                               ORDER BY Product">

                <SelectParameters>
                    <asp:SessionParameter 
                        Name="CategoryID"
                        SessionField="intCategoryID"
                        Type="Int32"
                        DefaultValue="1" />
                </SelectParameters>

            </asp:SqlDataSource>

            <!-- ListBox -->
            <asp:ListBox 
                ID="libProduct" 
                runat="server"
                DataSourceID="sdsListBoxProduct"
                DataTextField="Product"
                DataValueField="ProductID"
                Rows="7"
                Width="250px">
            </asp:ListBox>

        </div>
    </form>
</body>
</html>
