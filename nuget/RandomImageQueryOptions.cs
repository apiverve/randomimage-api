using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.RandomImage
{
    /// <summary>
    /// Query options for the Random Image API
    /// </summary>
    public class RandomImageQueryOptions
    {
        /// <summary>
        /// Category to pick from
        /// </summary>
        [JsonProperty("category")]
        public string Category { get; set; }

        /// <summary>
        /// small (500px wide) or medium (1280px wide)
        /// </summary>
        [JsonProperty("size")]
        public string Size { get; set; }

        /// <summary>
        /// Custom maximum width in pixels (16-1920); the image is resized to fit, never cropped
        /// </summary>
        [JsonProperty("width")]
        public int? Width { get; set; }

        /// <summary>
        /// Custom maximum height in pixels (16-1920)
        /// </summary>
        [JsonProperty("height")]
        public int? Height { get; set; }

        /// <summary>
        /// Number of distinct images to return (1-5)
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }
    }
}
