package func.yuanxiao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class YuanXiaoTool
   {
      
      private var m_mcView:MovieClip;
      
      private var m_mcToolItemVec:Vector.<YuanXiaoToolItem> = new Vector.<YuanXiaoToolItem>();
      
      public function YuanXiaoTool(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPanle();
      }
      
      private function initPanle() : void
      {
         var _loc3_:int = 0;
         m_mcView.visible = false;
         var _loc2_:SimpleButton = m_mcView["fla_btnClose"];
         _loc2_.addEventListener("click",onClosePanel);
         var _loc1_:SimpleButton = m_mcView["fla_btnNextPass"];
         _loc1_.addEventListener("click",onClosePanel);
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            m_mcToolItemVec.push(new YuanXiaoToolItem(m_mcView["fla_mcTooItem" + _loc3_],_loc3_));
            _loc3_++;
         }
      }
      
      public function onShowTool() : void
      {
         var _loc1_:int = 0;
         m_mcView.visible = true;
         _loc1_ = 0;
         while(_loc1_ < m_mcToolItemVec.length)
         {
            m_mcToolItemVec[_loc1_].updateScoreText();
            _loc1_++;
         }
      }
      
      public function onClosePanel(param1:MouseEvent) : void
      {
         m_mcView.visible = false;
         YuanXiaoControl.getInstance().onShowScore();
      }
   }
}

