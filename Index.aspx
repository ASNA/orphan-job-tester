<%@ Page Language="AVR" AutoEventWireup="false" CodeFile="Index.aspx.vr" Inherits="Index" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.1//EN" "http://www.w3.org/TR/xhtml11/DTD/xhtml11.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Orphan Jobs Example</title>
    <link rel="stylesheet" href="https://matcha.mizu.sh/matcha.css" />
</head>
<body>
    <form id="form1" runat="server">
    <div class="mb-3">
        <h1>Demonstrate IBM i orphan jobs with anti-pattern AVR code</h1>
        <p>This test page illustrates how not disconnecting DB objects creates orphan IBM i jobs.</p>
        <p>Beware that clicking a given button very quickly several times may produce a false positive on orphan jobs. For example, 
        clicking the Correct Behavior button will create multiple jobs. That is expected behavior. See the connection pooling article
        at the end bottom of this page. It explains that DataGate fulfills near-simultaneous job requests--and that's what clicking these buttons 
        quickly simulates. A debounce on these buttons could avoid this, but then you couldn't test near-simultaneous job requests.
        </p>
        <p>
        <asp:Panel ID="panelShowUserCount" runat="server" Visible="False">
            Current user jobs: <asp:Label ID="labelJobCount" runat="server" Text="0"></asp:Label>
                <asp:Label CssClass="py-3" ID="labelWarning" runat="server" Text="Orphan job possiblity!" Visible="False" Style="color: red;"></asp:Label>
            </p>
        </asp:Panel>
    </div>
    <div class="mb-3">
        <h3>Simple examples</h3>
        <asp:Button cssClass="test-button" ID="ButtonCorrect" runat="server" Text="Correct behavior" />
        <asp:Button ID="ButtonCreateOprhanJobsOpenFiles" runat="server" Text="Create orphan jobs with open files" />
        <asp:Button ID="ButtonCreateOrphanJobsClosedFiles" runat="server" Text="Create orphan jobs with no open files files" />
        <div class="mt-1" >
            <h3>Examples with a secondary class singleton pattern</h3>
            <asp:Button ID="ButtonWithClassGood" runat="server" Text="Test good singleton" />
            <asp:Button ID="ButtonWithClassBad" runat="server" Text="Test bad singleton" />
        </div>    
    </div>
    <div class="mb-3">
        <h3>Show user jobs on IBM i</h3>
        <pre>
WRKUSRJOB USER([UserName]) STATUS(*Active) JOBTYPE(*ACTIVE)
        </pre>
        <p>The [UserName] should be the user name in the Database Name used for the test.</p>
        <p>When running this test page inside Visual Studio, be sure IIS Express is ended before each test.</p>
    </div>
    <div class="mb-3">
        <h3>Resources</h3>
        <ul>
            <li><a href="https://www.asna.com/en/kb/datagate-connection-pooling">An explanation of connection pooling</a></li>
            <li><a href="https://www.asna.com/en/kb/understanding-end-user-jobs">An explanation of DataGate end-user jobs</a></li>
            <li><a href="https://www.asna.com/en/kb/singleton-db-pattern">A pattern to avoid orphan jobs</a></li>
        </ul>
    </div>

    </form>
</body>
</html>
