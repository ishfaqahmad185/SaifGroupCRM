<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="505Error.aspx.cs" Inherits="CRM.CRM._505Error" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>505 System Error</title>
    <link href="../assets/global/plugins.bundle.css" rel="stylesheet" />
    <link href="../assets/global/style.bundle.css" rel="stylesheet" />
	<style>
		.w-18{
			width:12% !important
		}
	</style>
</head>
	<body id="kt_body" class="bg-white">
	<form runat="server" method="post">
		<div class="d-flex flex-column flex-root">
		
			<div class="d-flex flex-column flex-column-fluid bgi-position-y-bottom position-x-center bgi-no-repeat bgi-size-contain bgi-attachment-fixed" style="background-image: url(../../assets/media/illustrations/progress-hd.png)">
				
				<div class="d-flex flex-column flex-column-fluid text-center p-10 py-lg-20">
			
					<a href="../../Portals/Dashboard/Dashboard.aspx" class="mb-10 pt-lg-20">
						<img alt="Logo" src="../assets/img/logo2.png" class="w-18" />
					</a>
					
					<div class="pt-lg-10">
					
						<h1 class="fw-bolder fs-4x text-gray-700 mb-10">System Error</h1>
						
						<div class="fw-bold fs-3 text-gray-400 mb-15">Something went wrong!  
					<br />Please try again later.</div>
					
						<div class="text-center">
							<asp:LinkButton runat="server" href="../../Portals/Dashboard/Dashboard.aspx" class="btn btn-lg btn-primary fw-bolder">Go to homepage</asp:LinkButton>
						</div>
					
					</div>
				
				</div>
			
				
		
			</div>

		</div>
	</form>	
	
        <script src="../assets/global/plugins.bundle.js"></script>
        <script src="../assets/global/scripts.bundle.js"></script>
	
	
	</body>
</html>
