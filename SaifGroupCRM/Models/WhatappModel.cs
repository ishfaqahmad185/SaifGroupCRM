using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class WhatappModel
    {
        public string @object { get; set; }
        public List<Entry> entry { get; set; }


    }

    // Root myDeserializedClass = JsonConvert.DeserializeObject<Root>(myJsonResponse);
    public class Change
    {
        public Value value { get; set; }

        public string field { get; set; }
    }

    public class Contact
    {
        public Profile profile { get; set; }
        public string wa_id { get; set; }
    }

    public class Entry
    {
        public string id { get; set; }
        public List<Change> changes { get; set; }
    }

    public class Message
    {
        public string from { get; set; }
        public string id { get; set; }
        public string timestamp { get; set; }
        public Text text { get; set; }
        public Reaction reaction { get; set; }
        public string type { get; set; }
        public Image image { get; set; }
        public Sticker sticker { get; set; }
        
    }

    public class Sticker
    {
        public string mime_type { get; set; }
        public string sha256 { get; set; }
        public string id { get; set; }
    }

    public class Image
    {
        public string caption { get; set; }
        public string mime_type { get; set; }
        public string sha256 { get; set; }
        public string id { get; set; }
    }

    public class Metadata
    {
        public string display_phone_number { get; set; }
        public string phone_number_id { get; set; }
    }

    public class Profile
    {
        public string name { get; set; }
    }

   

    public class Text
    {
        public string body { get; set; }
    }
    
    public class Reaction
    {
        public string message_id { get; set; }
        public string emoji { get; set; }
    }

    public class Value
    {
        public string messaging_product { get; set; }
        public Metadata metadata { get; set; }
        public List<Contact> contacts { get; set; }
        public List<Message> messages { get; set; }
        public List<Statuses> statuses { get; set; }
    }


    public class Statuses
    {
        public string id { get; set; }
        public string recipient_id { get; set; }
        public string status { get; set; }
        public string type { get; set; }
        public Conversation conversation { get; set; }
    }

    public class Conversation
    {
        public string id { get; set; }
        public string expiration_timestamp { get; set; }
        public Origin origin { get; set; }
    }

    public class Origin
    {
        public string type { get; set; }
    }



}