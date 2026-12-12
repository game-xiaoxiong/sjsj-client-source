package utils.fontStyleFormat.data
{
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.ByteArray;
   import utils.HashMap;
   
   public class FontStyleDataList
   {
      
      private static var m_format:TextFormat = new TextFormat();
      
      private var m_list:HashMap;
      
      public function FontStyleDataList()
      {
         super();
         this.m_list = new HashMap();
      }
      
      public function setFontStyleData(param1:FontStyleData) : void
      {
         this.m_list.put(param1.name,param1);
      }
      
      public function hasFontStyleData(param1:String) : Boolean
      {
         return this.m_list.containsKey(param1);
      }
      
      public function delFontStyleData(param1:String) : void
      {
         this.m_list.remove(param1);
      }
      
      public function getFontStyleData(param1:String) : FontStyleData
      {
         return this.m_list.getValue(param1);
      }
      
      public function values() : Array
      {
         return this.m_list.values();
      }
      
      public function getData() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         var _loc2_:Array = this.m_list.values();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            FontStyleData(_loc2_[_loc3_]).writeExternal(_loc1_);
            _loc3_++;
         }
         _loc1_.position = 0;
         return _loc1_;
      }
      
      public function formatTextFiled(param1:String, param2:TextField, param3:Boolean = false) : Boolean
      {
         var _loc5_:FontStyleData = null;
         var _loc4_:Number = 0;
         _loc5_ = this.m_list.getValue(param1);
         if(!_loc5_)
         {
            return false;
         }
         m_format.font = _loc5_.baseData.font;
         m_format.size = _loc5_.baseData.size;
         m_format.align = _loc5_.baseData.align;
         m_format.color = _loc5_.baseData.color;
         m_format.bold = _loc5_.baseData.bold;
         m_format.italic = _loc5_.baseData.italic;
         if(param3)
         {
            m_format.size = null;
            m_format.color = null;
         }
         param2.setTextFormat(m_format);
         param2.filters = _loc5_.filters;
         param2.height = _loc5_.baseData.size + _loc5_.baseData.size / 2;
         param2.multiline = _loc5_.baseData.multiline;
         if(param2.multiline)
         {
            param2.width = _loc4_;
            param2.wordWrap = true;
         }
         else
         {
            param2.wordWrap = false;
         }
         param2.autoSize = TextFieldAutoSize.CENTER;
         param2.selectable = _loc5_.baseData.selectable;
         _loc4_ = param2.width;
         return true;
      }
   }
}

