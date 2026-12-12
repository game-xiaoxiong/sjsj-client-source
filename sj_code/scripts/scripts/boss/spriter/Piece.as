package boss.spriter
{
   public class Piece
   {
      
      public var id:int;
      
      public var folder:int;
      
      private var m_originName:String;
      
      private var m_nowName:String;
      
      public var width:int;
      
      public var height:int;
      
      public var pivot_x:Number;
      
      public var pivot_y:Number;
      
      public function Piece()
      {
         super();
      }
      
      public function set name(param1:String) : void
      {
         this.m_originName = param1;
         this.m_nowName = param1.replace(/\//g,"_").replace(/ ./g,".").replace(/ /g,"_");
      }
      
      public function get name() : String
      {
         return this.m_nowName;
      }
      
      public function get folderId() : String
      {
         return this.folder + "_" + this.id;
      }
      
      public function get xmlString() : String
      {
         return "        <file id=\"" + this.id + "\" name=\"" + this.m_originName + "\" width=\"" + this.width + "\" height=\"" + this.height + "\" pivot_x=\"" + this.pivot_x + "\" pivot_y=\"" + this.pivot_y + "\"/>\r\n";
      }
   }
}

