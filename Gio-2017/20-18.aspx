<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="20-18.aspx.cs" Inherits="Gio_2017._20_18" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Categorías y Productos</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <!-- DataSource Categorías -->
            <asp:SqlDataSource 
                ID="sdsDropDownListCategory" 
                runat="server"
                ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=True"
                SelectCommand="SELECT CategoryID, Category FROM Category ORDER BY Category">
            </asp:SqlDataSource>

            <!-- DataSource Productos filtrados -->
            <asp:SqlDataSource 
                ID="sdsListBoxProduct" 
                runat="server"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT ProductID, Product FROM Product WHERE CategoryID = @CategoryID ORDER BY Product">

                <SelectParameters>
                    <asp:ControlParameter 
                        ControlID="ddlCategory" 
                        Name="CategoryID"
                        PropertyName="SelectedValue"
                        Type="Int32" />
                </SelectParameters>

            </asp:SqlDataSource>

            <!-- Label Categoría -->
            <asp:Label runat="server" Text="Category"></asp:Label>
            <br />

            <!-- DropDownList -->
            <asp:DropDownList 
                ID="ddlCategory" 
                runat="server" 
                AutoPostBack="true"
                DataSourceID="sdsDropDownListCategory"
                DataTextField="Category"
                DataValueField="CategoryID">
            </asp:DropDownList>
            <br />

            <!-- Label Producto -->
            <asp:Label runat="server" Text="Product"></asp:Label>
            <br />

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