package func.mallActivity
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   
   public class MallHotRankPanel
   {
      
      private var m_content:MovieClip;
      
      public function MallHotRankPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc4_:MallHotRankItem = null;
         var _loc1_:MallData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc4_ = new MallHotRankItem(m_content["fla_mcItem" + _loc3_] as MovieClip);
            _loc2_ = MallHotRankControl.getInstance().getDataByIndex(_loc3_);
            if(_loc2_ == -1)
            {
               _loc1_ = null;
            }
            else
            {
               _loc1_ = MallDataControl.getInstance().getMallDataByIndex(_loc2_);
            }
            _loc4_.resetItem(_loc1_);
            _loc3_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

