package func.lingJu
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class LingJuBigRewardPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcBigProgress:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_btnGo:F_button;
      
      private var m_btnReward:F_button;
      
      private var m_progress:int;
      
      private var m_txtNum:TextField;
      
      public function LingJuBigRewardPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_mcBigProgress = m_content["fla_mcBigProgress"];
         m_mcBigProgress.gotoAndStop(1);
         m_mc1 = m_content["fla_mc1"];
         m_mc1.gotoAndStop(1);
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"]);
         m_btnGo = new F_button(m_content["fla_btnGO"]);
         m_btnGo.addEventListener("click",onGo);
         m_btnReward = new F_button(m_content["fla_btnReward"]);
         m_btnReward.addEventListener("click",onReward);
         m_txtNum = m_content["fla_txtNum"];
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function update() : void
      {
         m_progress = LingJuControl.m_cheersProgress;
         m_mcBigProgress.gotoAndStop(int(m_progress / 10));
         m_grid.addOrUpdateIconByPropId(22044);
         if(LingJuControl.m_cheersFinish == 1)
         {
            m_btnReward.visible = false;
         }
         else
         {
            m_btnReward.visible = true;
         }
         if(m_progress == 1000)
         {
            m_btnReward.button.filters = [];
            m_btnGo.enabled = false;
            m_mc1.gotoAndStop(2);
         }
         else
         {
            m_btnReward.button.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGo.enabled = true;
         }
         onItemUpdate(null);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         if(LingJuControl.getInstance().checkOpenPanel())
         {
            _loc2_ = DataBackpackControl.getInstance().getCountBySubType(22044);
            if(_loc2_ < 1)
            {
               m_txtNum.htmlText = "<font color=\'#ff0000\'>" + _loc2_ + "/1</font>";
            }
            else
            {
               m_txtNum.htmlText = "<font color=\'#00ff00\'>" + _loc2_ + "/1</font>";
            }
         }
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:MallData = null;
         if(GameData.g_goodsList.getCountByItemId(22044) < 1)
         {
            _loc3_ = GameData.g_propList.getProp(22044);
            _loc2_ = MallDataControl.getInstance().getMallDataById(22044);
            if(_loc2_ == null)
            {
               PromptControl.getInstance().autoDestroyText(_loc3_.name + "不存在");
               return;
            }
            ShopControl.getInstance().openBuyWindow(_loc3_,0,0,_loc2_,true);
            return;
         }
         LingJuSend.requestBuildPlatformToast();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         if(m_progress == 1000)
         {
            LingJuSend.requestBigReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("曹操还没完全醉哦");
         }
      }
   }
}

