using Newtonsoft.Json;

namespace CRM.Models
{
    public class FirebaseResponse
    {
        [JsonProperty("isSuccess")]
        public bool IsSuccess { get; set; }
        [JsonProperty("message")]
        public string Message { get; set; }

       
    }
}
