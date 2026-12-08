using _Helper;
using BLL;
using ExtensionMethods;
using Newtonsoft.Json;
using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;

namespace SaifGroupCRM.Helper
{
    public class WhatsappHelper
    {

        #region Send Message

        public static async Task<HttpResponseMessage> SendWhatsappMessage(string PhoneNo,string Message)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();
            string WhatsappNo = GenericHelper.ConvertPhoneNo(PhoneNo);

            string messageData = Message;
            using (var httpClient = new HttpClient())
            {
                using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v15.0/{whatsappSettings.PhoneNoId}/messages"))
                {
                    request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");

                    request.Content = new StringContent("{\n \"messaging_product\": \"whatsapp\",\n\"recipient_type\": \"individual\",\n    \"to\": \"" + WhatsappNo + "\",\n    \"type\": \"text\",\n    \"text\": {\n       \"body\": \"" + messageData + "\"\n      \n    }\n\n}");
                    request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/json");

                    var response = await httpClient.SendAsync(request);

                   return response;


                }

            }
        }

        #endregion


        #region Whatsapp Send Media File

        public  async Task<HttpResponseMessage> SendWhatsappMediaFile(string contactNo, string fileType,string fileUrl)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            HttpResponseMessage response = new HttpResponseMessage();
            contactNo = GenericHelper.ConvertPhoneNo(contactNo);
            if (fileType.ToLower() == "image")
            {
                fileType = "image";
            }
            else if (fileType.ToLower() == "video")
            {
                fileType = "video";
                double size = GetFileSize(new Uri(fileUrl, UriKind.Absolute));
                if (size <= (16).ToDouble())
                {
                    fileType = "video";

                }
                else if (size > (16).ToDouble() && size < (100).ToDouble())
                {
                    fileType = "document";

                }
                else
                {
                    throw new Exception("File Size is More then 100 Mb");
                  
                }

            }
            else
            {
                fileType = "document";
            }
            WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();
            using (var httpClient = new HttpClient())
            {
                using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v15.0/{whatsappSettings.PhoneNoId}/messages"))
                {
                    request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");

                    request.Content = new StringContent("{\n \"messaging_product\": \"whatsapp\",\n\"recipient_type\": \"individual\",\n    \"to\": \"" + contactNo + "\",\n    \"type\": \"" + fileType + "\",\n    \"" + fileType + "\": {\n       \"link\": \"" + fileUrl + "\"\n      \n    }\n\n}");
                    request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/json");

                     response = await httpClient.SendAsync(request);

                    return response;

                }
            }
        }

        

        #endregion

        #region Send Whatsapp Template

        public async Task<HttpResponseMessage> SendWhatsapptemplate (string templateId,string Name,string PhoneNo)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
          

                WhatsappTemplate whatsappTemplate = whatsAppChatRepository.GetWhatsappTemplateById(templateId);

                string fileName = FileName(whatsappTemplate.MediaUrl);

                string HeaderText = "";

                if (whatsappTemplate.FileType.ToLower() == "none")
                {

                }
                else if (whatsappTemplate.FileType.ToLower() == "text")
                {

                }
                else
                {
                    if (whatsappTemplate.FileType.ToLower() == "image")
                    {
                        HeaderText = "{\"type\":\"header\",\"parameters\":[{\"type\":\"" + whatsappTemplate.FileType.ToLower() + "\",\"" + whatsappTemplate.FileType.ToLower() + "\":{\"link\":\"" + whatsappTemplate.MediaUrl + "\"}}]},";

                    }
                    else
                    {
                        HeaderText = "{\"type\":\"header\",\"parameters\":[{\"type\":\"" + whatsappTemplate.FileType.ToLower() + "\",\"" + whatsappTemplate.FileType.ToLower() + "\":{\"link\":\"" + whatsappTemplate.MediaUrl + "\",\"filename\":\"" + fileName + "\"}}]},";

                    }
                }

                
                    using (var httpClient = new HttpClient())
                    {
                        WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                        string whatsappName = Name;
                        string WhatsappNo = GenericHelper.ConvertPhoneNo(PhoneNo).Trim();
                        using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v15.0/{whatsappSettings.PhoneNoId}/messages"))
                        {
                            request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");
                            string MessgeData = "{\"messaging_product\":\"whatsapp\",\"recipient_type\":\"individual\",\"to\":\"" + WhatsappNo + "\",\"type\":\"template\",\"template\":{\"name\":\"" + whatsappTemplate.WhatsappTemplateName + "\",\"language\":{\"code\":\"" + whatsappTemplate.Language + "\"},\"components\":[" + HeaderText + "{\"type\":\"body\",\"parameters\":[{\"type\":\"text\",\"text\":\"" + whatsappName + "\"}]}]}}";
                            request.Content = new StringContent(MessgeData);
                            request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/json");

                            var response = await httpClient.SendAsync(request);

                    return response;


                        }

                    }
                




            
        }

        private string FileName(string url)
        {
            string fileName = "";

            string fileType = url.ToString().Split('.').Last();
            if (fileType.ToLower() == "mp4")
            {
                fileName = "HubCRM_Video_" + DateTime.Now.ToString("ddMMMyy_hhmm") + ".mp4";
            }
            else if (fileType.ToLower() == "jpg")
            {
                fileName = "HubCRM_Image_" + DateTime.Now.ToString("ddMMMyy_hhmm") + ".jpg";
            }
            else if (fileType.ToLower() == "jpeg")
            {
                fileName = "HubCRM_Image_" + DateTime.Now.ToString("ddMMMyy_hhmm") + ".jpeg";
            }
            else if (fileType.ToLower() == "pdf")
            {
                fileName = "HubCRM_Document_" + DateTime.Now.ToString("ddMMMyy_hhmm") + ".pdf";

            }
            else if (fileType.ToLower() == "txt")
            {
                fileName = "HubCRM_Document_" + DateTime.Now.ToString("ddMMMyy_hhmm") + ".txt";
            }

            return fileName;

        }

        #endregion

        #region WhatsAppTemplate

        #region Create Whatsapp Template


        public async Task<HttpResponseMessage> CreateWhatsappTemplate(CreateWhatsappTemplateModel model)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            string headerType = "";
            string headertext = "";
            if (model.HeaderType == "None")
            {


            }
            else if (model.HeaderType == "Text")
            {
                headerType = "TEXT";
                headertext = $"\"text\": \"{ model.HeaderText.ToString()}\"";

            }
            else if (model.HeaderType == "Media")
            {
                string MediaType = model.MediaType .ToString();

                headerType = MediaType;
                string fileTypeId = "";
                string filename = "";
                string fileType = model.MediaURL.ToString().Split('.').Last();
                if (fileType.ToLower() == "mp4")
                {
                    fileTypeId = "video/mp4";
                    filename = "test.mp4";
                }
                else if (fileType.ToLower() == "png")
                {
                    fileTypeId = "image/png";
                    filename = "test.png";
                }
                else if (fileType.ToLower() == "jpg")
                {
                    fileTypeId = "image/jpeg";
                    filename = "test.jpg";
                }
                else if (fileType.ToLower() == "jpeg")
                {
                    fileTypeId = "image/jpeg";
                    filename = "test.jpeg";
                }
                else if (fileType.ToLower() == "pdf")
                {
                    fileTypeId = "application/pdf";
                    filename = "test.pdf";

                }
                else if (fileType.ToLower() == "txt")
                {
                    fileTypeId = "application/txt";
                    filename = "test.txt";
                }
                string sessionId = await CreateSession(model.MediaURL.ToString(), fileTypeId, filename);
                string handler = await GetFileSessions(sessionId, model.MediaURL.ToString());

                headertext = "\"example\":{\"header_handle\":[\"" + handler.Trim().ToString() + "\"]}";
            }

            

            using (var httpClient = new HttpClient())
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v15.0/{whatsappSettings.WhatsappAccountId}/message_templates"))
                {



                    request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");
                    string MessgeData = "{\"name\":\"" + model.TemplateName + "\",\"language\":\"" + model.Language.ToString() + "\",\"category\":\"" + model.Category.ToString() + "\",\"components\":[{\"type\":\"BODY\",\"text\":\"" + model.BodyText + "\",\"example\":{\"body_text\":[[\"body-example-1\"]]}},{\"type\":\"HEADER\",\"format\":\"" + headerType + "\"," + headertext + "},{\"type\":\"FOOTER\",\"text\":\"" + model.FooterText + "\"},{\"type\":\"BUTTONS\",\"buttons\":[{\"type\":\"URL\",\"text\":\"" + model.FooterButtonText + "\",\"url\":\"" + model.FooterButtonURL + "\"}]}]}";



                    request.Content = new StringContent(MessgeData);
                    request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/json");

                    var response = await httpClient.SendAsync(request);
                    
                    return response;

                 
                }



                

            }
        }


        private  async Task<string> CreateSession(string filePath, string fileType, string fileName)
        {
            try
            {
                WhatsAppChatRepository whatsAppChatRepository =new WhatsAppChatRepository();
                  WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();
                var sessionId = "";
                using (var httpClient = new HttpClient())
                {
                    using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v14.0/{whatsappSettings.AppId}/uploads"))
                    {
                        request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");
                        string filesize = GetFileSize(new Uri(filePath, UriKind.Absolute)).ToString();
                        request.Content = new StringContent("{\"file_length\":\"" + filesize + "\",\"file_type\":\"" + fileType + "\",\"file_name\":\"" + fileName + "\"}");
                        request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/json");

                        var response = await httpClient.SendAsync(request);
                        if (!response.IsSuccessStatusCode)
                            return null;

                        var responseContent = response.Content.ReadAsStringAsync().Result;
                        var result = System.Text.Json.JsonSerializer.Deserialize<SessionResponse>(responseContent);
                        sessionId = result.id;
                    }

                }
                return sessionId;
            }
            catch (Exception)
            {

                throw;
            }

        }

        private async Task<string> GetFileSessions(string sessionId, string image)
        {
            try
            {
                WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                var handle = "";
                byte[] dataBinary = null;
                using (var webClient = new WebClient())
                {
                    dataBinary = webClient.DownloadData(image);
                }

                using (var httpClient = new HttpClient())
                {
                    using (var request = new HttpRequestMessage(new HttpMethod("POST"), $"https://graph.facebook.com/v14.0/{sessionId}"))
                    {
                        request.Headers.TryAddWithoutValidation("Authorization", $"OAuth {whatsappSettings.AccessToken}");
                        request.Headers.TryAddWithoutValidation("file_offset", "0");

                        request.Content = new ByteArrayContent(dataBinary);
                        request.Content.Headers.ContentType = MediaTypeHeaderValue.Parse("application/x-www-form-urlencoded");

                        var response = await httpClient.SendAsync(request);
                        if (!response.IsSuccessStatusCode)
                            return null;

                        var responseContent = response.Content.ReadAsStringAsync().Result;
                        var result = System.Text.Json.JsonSerializer.Deserialize<MediaUploadSessionResponse>(responseContent);
                        handle = result.h;
                    }
                }

                return handle;

            }
            catch (Exception)
            {

                throw;
            }
        }

        private static double GetFileSize(Uri uriPath)
        {
            var webRequest = HttpWebRequest.Create(uriPath);
            webRequest.Method = "HEAD";

            using (var webResponse = webRequest.GetResponse())
            {
                var fileSize = webResponse.Headers.Get("Content-Length");
                var fileSizeInMegaByte = Convert.ToDouble(fileSize);
                return fileSizeInMegaByte;
            }
        }

        #endregion


        #region Get and Delete WhatsApp Template





        public static async Task<HttpResponseMessage> GetWhatsappMessageTemplate()
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            WhatsappMessageTemplate whatsappMessageTemplate = new WhatsappMessageTemplate();
            WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();


            using (var httpClient = new HttpClient())
            {
                using (var request = new HttpRequestMessage(new HttpMethod("GET"), $"https://graph.facebook.com/v15.0/{whatsappSettings.WhatsappAccountId}/message_templates"))
                {
                    request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");

                    var response = await httpClient.SendAsync(request);

                    return response;
                }
            }

        

        } 
        
        
        public static async Task<HttpResponseMessage> DeleteWhatsappMessageTemplate(string id)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            WhatsappMessageTemplate whatsappMessageTemplate = new WhatsappMessageTemplate();
            WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();


            using (var httpClient = new HttpClient())
            {

                using (var request = new HttpRequestMessage(new HttpMethod("DELETE"), $"https://graph.facebook.com/v15.0/{whatsappSettings.WhatsappAccountId}/message_templates?name=" + id))
                {


                    request.Headers.TryAddWithoutValidation("Authorization", $"Bearer {whatsappSettings.AccessToken}");


                    var response = await httpClient.SendAsync(request);

                    return response;
                }
            }

        

        }


        #endregion

        #endregion
    }
}