package func.yuanxiao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class YuanXiaoEndGame
   {
      
      private var m_mcView:MovieClip;
      
      private var m_txtTip:F_label;
      
      private var m_vecGrid:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      private var m_rewardPass:int;
      
      public function YuanXiaoEndGame(param1:MovieClip)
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
         var _loc1_:SimpleButton = m_mcView["fla_btnRec"];
         _loc1_.addEventListener("click",onClosePanel);
         m_mcView["fla_btnRec"].visible = false;
         m_txtTip = new F_label(m_mcView["fla_txtTip"]);
         m_txtTip.text = "";
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            m_vecGrid.push(new F_absGrid(_loc3_,m_mcView["fla_grid" + _loc3_]));
            _loc3_++;
         }
      }
      
      public function onShow() : void
      {
         var _loc1_:int = 0;
         m_txtTip.text = "";
         _loc1_ = 0;
         while(_loc1_ < m_vecGrid.length)
         {
            m_vecGrid[_loc1_].visible = false;
            _loc1_++;
         }
         m_mcView.visible = true;
      }
      
      public function onClosePanel(param1:MouseEvent) : void
      {
         m_mcView.visible = false;
      }
   }
}

