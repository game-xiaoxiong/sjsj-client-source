package utils.fontStyleFormat.data
{
   import flash.filters.DropShadowFilter;
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class DropShadowFilterData extends Data
   {
      
      private var m_dropShadowFilter:DropShadowFilter;
      
      public function DropShadowFilterData()
      {
         super();
         type = DataType.DROP_SHADOW_FILTER;
      }
      
      public function get dropShadowFilter() : DropShadowFilter
      {
         return this.m_dropShadowFilter;
      }
      
      public function set dropShadowFilter(param1:DropShadowFilter) : void
      {
         this.m_dropShadowFilter = param1;
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         this.m_dropShadowFilter = new DropShadowFilter();
         this.m_dropShadowFilter.distance = param1.readFloat();
         this.m_dropShadowFilter.angle = param1.readFloat();
         this.m_dropShadowFilter.color = param1.readUnsignedInt();
         this.m_dropShadowFilter.alpha = param1.readFloat();
         this.m_dropShadowFilter.blurX = param1.readFloat();
         this.m_dropShadowFilter.blurY = param1.readFloat();
         this.m_dropShadowFilter.strength = param1.readFloat();
         this.m_dropShadowFilter.quality = param1.readInt();
         this.m_dropShadowFilter.inner = param1.readBoolean();
         this.m_dropShadowFilter.knockout = param1.readBoolean();
         this.m_dropShadowFilter.hideObject = param1.readBoolean();
      }
      
      override protected function writeData(param1:IDataOutput) : void
      {
         param1.writeFloat(this.m_dropShadowFilter.distance);
         param1.writeFloat(this.m_dropShadowFilter.angle);
         param1.writeUnsignedInt(this.m_dropShadowFilter.color);
         param1.writeFloat(this.m_dropShadowFilter.alpha);
         param1.writeFloat(this.m_dropShadowFilter.blurX);
         param1.writeFloat(this.m_dropShadowFilter.blurY);
         param1.writeFloat(this.m_dropShadowFilter.strength);
         param1.writeInt(this.m_dropShadowFilter.quality);
         param1.writeBoolean(this.m_dropShadowFilter.inner);
         param1.writeBoolean(this.m_dropShadowFilter.knockout);
         param1.writeBoolean(this.m_dropShadowFilter.hideObject);
      }
   }
}

