package utils.fontStyleFormat.data
{
   import flash.filters.BlurFilter;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.IDataOutput;
   
   public class FontStyleData
   {
      
      private var m_name:String;
      
      private var m_BaseData:BaseStyleData;
      
      private var m_glowFilterData:GlowFilterData;
      
      private var m_dropShadowFilterData:DropShadowFilterData;
      
      private var m_blurFilterData:BlurFilterData;
      
      public function FontStyleData(param1:String = null)
      {
         super();
         this.name = param1;
         this.m_BaseData = new BaseStyleData();
         this.m_glowFilterData = new GlowFilterData();
         this.m_dropShadowFilterData = new DropShadowFilterData();
         this.m_blurFilterData = new BlurFilterData();
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function set name(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function get baseData() : BaseStyleData
      {
         return this.m_BaseData;
      }
      
      public function set baseData(param1:BaseStyleData) : void
      {
         this.m_BaseData = param1;
      }
      
      public function get glowFilter() : GlowFilter
      {
         return this.m_glowFilterData.glowFilter;
      }
      
      public function set glowFilter(param1:GlowFilter) : void
      {
         this.m_glowFilterData.glowFilter = param1;
      }
      
      public function get dropShadowFilter() : DropShadowFilter
      {
         return this.m_dropShadowFilterData.dropShadowFilter;
      }
      
      public function set dropShadowFilter(param1:DropShadowFilter) : void
      {
         this.m_dropShadowFilterData.dropShadowFilter = param1;
      }
      
      public function get blurFilter() : BlurFilter
      {
         return this.m_blurFilterData.blurFilter;
      }
      
      public function set blurFilter(param1:BlurFilter) : void
      {
         this.m_blurFilterData.blurFilter = param1;
      }
      
      public function get filters() : Array
      {
         var _loc1_:Array = new Array();
         if(Boolean(this.m_glowFilterData.glowFilter))
         {
            _loc1_.push(this.m_glowFilterData.glowFilter);
         }
         if(Boolean(this.m_dropShadowFilterData.dropShadowFilter))
         {
            _loc1_.push(this.m_dropShadowFilterData.dropShadowFilter);
         }
         if(Boolean(this.m_blurFilterData.blurFilter))
         {
            _loc1_.push(this.m_blurFilterData.blurFilter);
         }
         return _loc1_;
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         if(!this.name)
         {
            throw Error("The name is must not null!");
         }
         var _loc2_:ByteArray = new ByteArray();
         this.m_BaseData.writeExternal(_loc2_);
         if(Boolean(this.m_glowFilterData.glowFilter))
         {
            this.m_glowFilterData.writeExternal(_loc2_);
         }
         if(Boolean(this.m_blurFilterData.blurFilter))
         {
            this.m_blurFilterData.writeExternal(_loc2_);
         }
         if(Boolean(this.m_dropShadowFilterData.dropShadowFilter))
         {
            this.m_dropShadowFilterData.writeExternal(_loc2_);
         }
         param1.writeUTF(this.name);
         param1.writeInt(_loc2_.length);
         param1.writeBytes(_loc2_,0,_loc2_.length);
      }
      
      public function readExternal(param1:ByteArray) : void
      {
         this.name = param1.readUTF();
         var _loc2_:int = param1.readInt();
         var _loc3_:ByteArray = new ByteArray();
         param1.readBytes(_loc3_,_loc3_.position,_loc2_);
         this.readRecursion(_loc3_);
      }
      
      public function formatTextFiled(param1:TextField) : void
      {
      }
      
      private function readRecursion(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case DataType.BASE:
               this.m_BaseData.readExternal(param1);
               break;
            case DataType.BLUR_FILTER:
               this.m_blurFilterData.readExternal(param1);
               break;
            case DataType.DROP_SHADOW_FILTER:
               this.m_dropShadowFilterData.readExternal(param1);
               break;
            case DataType.GLOW_FILTER:
               this.m_glowFilterData.readExternal(param1);
         }
         if(param1.position == param1.length)
         {
            return;
         }
         this.readRecursion(param1);
      }
   }
}

