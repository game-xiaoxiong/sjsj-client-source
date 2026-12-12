package func.yuanxiao
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   
   public class YuanXiaoPassSocre
   {
      
      private var m_mcView:MovieClip;
      
      private var m_txtTip:F_label;
      
      public function YuanXiaoPassSocre(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPanle();
      }
      
      private function initPanle() : void
      {
         m_mcView.visible = false;
         m_txtTip = new F_label(m_mcView["fla_txtPassTip"]);
         m_txtTip.bold = true;
      }
      
      public function onShow() : void
      {
         var _loc1_:int = YuanXiaoData.getInstance().iCurPass;
         var _loc2_:Object = YuanXiaoData.getInstance().onGetPassInfoByPassId(_loc1_);
         m_mcView.visible = false;
         m_txtTip.text = "第" + _loc1_ + "关目标：" + "\n" + "小元宵数量：" + int(_loc2_.GoalScore);
         disappear(null);
      }
      
      public function disappear(param1:Object) : void
      {
         m_mcView.visible = false;
         YuanXiaoControl.getInstance().onStartPlayGame();
         m_mcView.alpha = 1;
      }
   }
}

