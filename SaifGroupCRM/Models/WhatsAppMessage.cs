using System.Collections.Generic;
using Newtonsoft.Json;

namespace FacebookLeadAdsWebhooks.Model
{
    public class WhatsAppMessage
    {
        [JsonProperty("contacts")]
        public List<Contacts> Contacts { get; set; }

        [JsonProperty("messages")]
        public List<Messages> Messages { get; set; }
    }

    public class Address
    {
        public string city { get; set; }
        public string country { get; set; }
        public string country_code { get; set; }
        public string state { get; set; }
        public string street { get; set; }
        public string type { get; set; }
        public string zip { get; set; }
    }

   

    public class Email
    {
        public string email { get; set; }
        public string type { get; set; }
    }

    public class Im
    {
        public string service { get; set; }
        public string user_id { get; set; }
    }

   

    public class Name
    {
        public string first_name { get; set; }
        public string formatted_name { get; set; }
        public string last_name { get; set; }
    }

    public class Org
    {
        public string company { get; set; }
    }

    public class Phone
    {
        public string phone { get; set; }
        public string type { get; set; }
        public string wa_id { get; set; }
    }

    public class Url
    {
        public string url { get; set; }
        public string type { get; set; }
    }

    public class Contacts
    {
        [JsonProperty("profile")]
        public Profile Profile { get; set; }

        [JsonProperty("Addresses")]
        public List<Address> Addresses { get; set; }

        [JsonProperty("Birthday")]
        public string birthday { get; set; }

        [JsonProperty("emails")]
        public List<Email> Emails { get; set; }
      
        [JsonProperty("ims")]
        public List<Im> Ims { get; set; }
       
        [JsonProperty("name")]
        public Name Name { get; set; }
        
        [JsonProperty("org")]
        public Org Org { get; set; }

        [JsonProperty("phones")]
        public List<Phone> Phones { get; set; }

        [JsonProperty("urls")]
        public List<Url> Urls { get; set; }

         [JsonProperty("wa_id")]
        public string Wa_id { get; set; }

    }

    public class Profile
    {
        [JsonProperty("name")]
        public string Name { get; set; }



    }

    public class Messages
    {
        [JsonProperty("from")]
        public string From { get; set; }

        [JsonProperty("id")]
        public string Id { get; set; }
        
        [JsonProperty("image")]
        public Image Image { get; set; }
                
        [JsonProperty("location")]
        public Location Location { get; set; } 
        
        [JsonProperty("timestamp")]
        public string Timestamp { get; set; }

        [JsonProperty("body")]
        public Text Text { get; set; } 
        
        [JsonProperty("type")]
        public string Type { get; set; }

        [JsonProperty("contacts")]
        public List<Contacts> contacts { get; set; }

        [JsonProperty("document")]
        public Document Document { get; set; }

        [JsonProperty("voice")]
        public Voice Voice { get; set; }

        [JsonProperty("sticker")]
        public Sticker Sticker { get; set; }

        [JsonProperty("errors")]
        public List<Error> Errors { get; set; }

        [JsonProperty("context")]
        public Context Context { get; set; }

        [JsonProperty("identity")]
        public Identity identity { get; set; } 
        
        [JsonProperty("interactive")]
        public Interactive Interactive { get; set; }

    }

    public class Interactive
    {
        public string type { get; set; }
        public ListReply list_reply { get; set; }
    }

    public class ListReply
    {
        public string title { get; set; }
        public string id { get; set; }
        public string description { get; set; }
    }

    public class Context
    {
        public bool forwarded { get; set; }
        public bool frequently_forwarded { get; set; }
        public string from { get; set; }
        public string id { get; set; }
    }


    public class Identity
    {
        public bool acknowledged { get; set; }
        public long created_timestamp { get; set; }
        public string hash { get; set; }
    }
    public class Error
    {
        public int code { get; set; }
        public string details { get; set; }
        public string title { get; set; }
    }


    public class Metadata
    {
        [JsonProperty("sticker-pack-id")]
        public string StickerPackId { get; set; }

        [JsonProperty("sticker-pack-name")]
        public string StickerPackName { get; set; }

        [JsonProperty("sticker-pack-publisher")]
        public string StickerPackPublisher { get; set; }
        public List<string> emojis { get; set; }

        [JsonProperty("ios-app-store-link")]
        public string IosAppStoreLink { get; set; }

        [JsonProperty("android-app-store-link")]
        public string AndroidAppStoreLink { get; set; }

        [JsonProperty("is-first-party-sticker")]
        public string IsFirstPartySticker { get; set; }
    }

     public class Sticker
    {
        public string id { get; set; }
        public Metadata metadata { get; set; }
        public string mime_type { get; set; }
        public string sha256 { get; set; }
    }



    public class Voice
    {
        public string file { get; set; }
        public string id { get; set; }
        public string mime_type { get; set; }
        public string sha256 { get; set; }
    }

    public class Location
    {
        [JsonProperty("address")]
        public string Address { get; set; }
        
        [JsonProperty("latitude")]
        public string Latitude { get; set; }
        
        [JsonProperty("longitude")]
        public string Longitude { get; set; }
        
        [JsonProperty("name")]
        public string Name { get; set; }
       
        [JsonProperty("url")]
        public string Url { get; set; }
     

    }

    public class Image
    {
        [JsonProperty("file")]
        public string File { get; set; }
       
        [JsonProperty("id")]
        public string Id { get; set; }
        
        [JsonProperty("mime_type")]
        public string Mime_type { get; set; }
        
        [JsonProperty("sha256")]
        public string Sha256 { get; set; } 
        
        [JsonProperty("caption")]
        public string Caption { get; set; }

    }
  public  class Text
    {
        [JsonProperty("body")]
        public string Body { get; set; }
    }

    public class Document
    {
        public string caption { get; set; }
        public string file { get; set; }
        public string id { get; set; }
        public string mime_type { get; set; }
        public string sha256 { get; set; }
    }

}