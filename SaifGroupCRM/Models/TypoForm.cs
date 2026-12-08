using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Models
{
    public class TypoForm
    {

        public string event_id { get; set; }
        public string event_type { get; set; }
        public FormResponse form_response { get; set; }
    }
    // Root myDeserializedClass = JsonConvert.DeserializeObject<Root>(myJsonResponse);
    public class Answer
    {
        public string type { get; set; }
        public string text { get; set; }
        public Field field { get; set; }
        public Choice choice { get; set; }
        public string email { get; set; }
        public string phone_number { get; set; }
    }

    public class Choice
    {
        public string id { get; set; }
        public string label { get; set; }
    }

    public class Choice2
    {
        public string label { get; set; }
    }

    public class Definition
    {
        public string id { get; set; }
        public string title { get; set; }
        public List<Field> fields { get; set; }
    }

    public class Field
    {
        public string id { get; set; }
        public string @ref { get; set; }
        public string type { get; set; }
        public string title { get; set; }
        public Properties properties { get; set; }
        public List<Choice> choices { get; set; }
    }

    public class Field2
    {
        public string id { get; set; }
        public string type { get; set; }
        public string @ref { get; set; }
    }

    public class FormResponse
    {
        public string form_id { get; set; }
        public string token { get; set; }
        public DateTime landed_at { get; set; }
        public DateTime submitted_at { get; set; }
        public Definition definition { get; set; }
        public List<Answer> answers { get; set; }
    }

    public class Properties
    {
    }

   



}