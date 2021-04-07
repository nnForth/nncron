 Dim omail  
 On Error Resume Next  
 Set omail = CreateObject("CDO.Message")  
     omail.From = "nemtsev@konovalov.pskov.ru"  
     omail.To = "%MY-SEND-TO ASCIIZ>%"
     omail.Textbody = "Server was stopped cause an error. Send:" & Now 
     omail.Configuration.Fields.Item _  
         ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2  
     omail.Configuration.Fields.Item _  
         ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "ms"  
     omail.Configuration.Fields.Item _  
         ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25  
     omail.Configuration.Fields.Update  
     omail.Send  
 if Err<>0 Then Err.Clear  
 Set omail = Nothing  
 Wscript.Quit  