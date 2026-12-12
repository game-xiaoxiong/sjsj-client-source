package utils.fontStyleFormat.data
{
   import flash.filters.GlowFilter;
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class GlowFilterData extends Data
   {
      
      private var m_glowFilter:GlowFilter;
      
      public function GlowFilterData()
      {
         super();
         this.type = DataType.GLOW_FILTER;
      }
      
      public function get glowFilter() : GlowFilter
      {
         return this.m_glowFilter;
      }
      
      public function set glowFilter(param1:GlowFilter) : void
      {
         this.m_glowFilter = param1;
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         this.m_glowFilter = new GlowFilter();
         this.m_glowFilter.color = param1.readUnsignedInt();
         this.m_glowFilter.alpha = param1.readFloat();
         this.m_glowFilter.blurX = param1.readFloat();
         this.m_glowFilter.blurY = param1.readFloat();
         this.m_glowFilter.strength = param1.readFloat();
         this.m_glowFilter.quality = param1.readInt();
         this.m_glowFilter.inner = param1.readBoolean();
         this.m_glowFilter.knockout = param1.readBoolean();
      }
      
      override protected function writeData(param1:IDataOutput) : void
      {
         param1.writeUnsignedInt(this.m_glowFilter.color);
         param1.writeFloat(this.m_glowFilter.alpha);
         param1.writeFloat(this.m_glowFilter.blurX);
         param1.writeFloat(this.m_glowFilter.blurY);
         param1.writeFloat(this.m_glowFilter.strength);
         param1.writeInt(this.m_glowFilter.quality);
         param1.writeBoolean(this.m_glowFilter.inner);
         param1.writeBoolean(this.m_glowFilter.knockout);
      }
   }
}

