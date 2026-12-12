package utils.fontStyleFormat.data
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class BaseStyleData extends Data
   {
      
      private var m_font:String = "宋体";
      
      private var m_Italic:Boolean;
      
      private var m_bold:Boolean;
      
      private var m_color:uint;
      
      private var m_align:String = "left";
      
      private var m_size:int = 12;
      
      private var m_multiline:Boolean;
      
      private var m_selectable:Boolean = true;
      
      public function BaseStyleData()
      {
         super();
         this.type = DataType.BASE;
      }
      
      public function get font() : String
      {
         return this.m_font;
      }
      
      public function set font(param1:String) : void
      {
         this.m_font = param1;
      }
      
      public function set italic(param1:Boolean) : void
      {
         this.m_Italic = param1;
      }
      
      public function get italic() : Boolean
      {
         return this.m_Italic;
      }
      
      public function set bold(param1:Boolean) : void
      {
         this.m_bold = param1;
      }
      
      public function get bold() : Boolean
      {
         return this.m_bold;
      }
      
      public function set color(param1:uint) : void
      {
         this.m_color = param1;
      }
      
      public function get color() : uint
      {
         return this.m_color;
      }
      
      public function set align(param1:String) : void
      {
         this.m_align = param1;
      }
      
      public function get align() : String
      {
         return this.m_align;
      }
      
      public function set size(param1:int) : void
      {
         this.m_size = param1;
      }
      
      public function get size() : int
      {
         return this.m_size;
      }
      
      public function get multiline() : Boolean
      {
         return this.m_multiline;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         this.m_multiline = param1;
      }
      
      public function get selectable() : Boolean
      {
         return this.m_selectable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         this.m_selectable = param1;
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         this.font = param1.readUTF();
         this.bold = param1.readBoolean();
         this.italic = param1.readBoolean();
         this.color = param1.readUnsignedInt();
         this.align = param1.readUTF();
         this.size = param1.readInt();
         this.selectable = param1.readBoolean();
         this.multiline = param1.readBoolean();
      }
      
      override protected function writeData(param1:IDataOutput) : void
      {
         param1.writeUTF(this.font);
         param1.writeBoolean(this.bold);
         param1.writeBoolean(this.italic);
         param1.writeUnsignedInt(this.color);
         param1.writeUTF(this.align);
         param1.writeInt(this.size);
         param1.writeBoolean(this.selectable);
         param1.writeBoolean(this.multiline);
      }
   }
}

