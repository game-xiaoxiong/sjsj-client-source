package utils.fontStyleFormat.data
{
   import flash.filters.BlurFilter;
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   
   public class BlurFilterData extends Data
   {
      
      private var m_blurFilter:BlurFilter;
      
      public function BlurFilterData()
      {
         super();
         type = DataType.BLUR_FILTER;
      }
      
      public function get blurFilter() : BlurFilter
      {
         return this.m_blurFilter;
      }
      
      public function set blurFilter(param1:BlurFilter) : void
      {
         this.m_blurFilter = param1;
      }
      
      override public function readExternal(param1:IDataInput) : void
      {
         this.m_blurFilter = new BlurFilter();
         this.m_blurFilter.blurX = param1.readFloat();
         this.m_blurFilter.blurY = param1.readFloat();
         this.m_blurFilter.quality = param1.readInt();
      }
      
      override protected function writeData(param1:IDataOutput) : void
      {
         param1.writeFloat(this.m_blurFilter.blurX);
         param1.writeFloat(this.m_blurFilter.blurY);
         param1.writeInt(this.m_blurFilter.quality);
      }
   }
}

