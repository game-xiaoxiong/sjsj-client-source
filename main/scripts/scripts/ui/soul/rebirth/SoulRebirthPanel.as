package ui.soul.rebirth
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SoulRebirthPanel extends F_displayPlugin
   {
      
      private static const REBIRTH_ITEM:int = 12216;
      
      private var m_content:MovieClip;
      
      private var m_sealPanel:SoulSealPanel;
      
      private var m_txtDesc:F_label;
      
      private var m_mcRebirth:MovieClip;
      
      private var m_txtCount:F_label;
      
      private var m_btnRebirth:SimpleButton;
      
      private var m_own:int;
      
      private var m_need:int = 1;
      
      private var m_alert:Boolean;
      
      public function SoulRebirthPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         m_mcRebirth = m_content["fla_mcRebirth"];
         m_sealPanel = new SoulSealPanel(m_content["fla_mcSeal"]);
         m_sealPanel.visible = false;
         m_txtDesc = new F_label(m_mcRebirth["fla_txtDesc"]);
         m_txtDesc.text = "1、每5级获得一次额外属性加点点数 \n\n2、转生后才能进入专属副本 \n\n3、每级属性成长值比转生前高 \n\n4、等级降至60级（前60级属性会重新计算）\n\n5、武魂达到100级才能转生，概率性转生成功";
         m_txtCount = new F_label(m_mcRebirth["fla_txtCount"]);
         m_btnRebirth = m_mcRebirth["fla_btnRebirth"] as SimpleButton;
         m_btnRebirth.addEventListener("click",onRebirthClick);
         var _loc1_:F_absGrid = new F_absGrid(1,m_mcRebirth["fla_mcItem"]);
         _loc1_.addOrUpdateIconByPropId(12216);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         m_own = DataBackpackControl.getInstance().getCountBySubType(12216);
         if(m_own < m_need)
         {
            m_txtCount.htmlText = "<font color=\'#ff0000\'>" + m_own + "/" + m_need + "</font>";
         }
         else
         {
            m_txtCount.htmlText = "<font color=\'#00ff00\'>" + m_own + "/" + m_need + "</font>";
         }
      }
      
      private function onRebirthClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(SoulModel.getInstance().curShowSoul.ball.soulBallLv < 100)
         {
            PromptControl.getInstance().autoDestroyText("武魂等级达100级才可以转生");
            return;
         }
         if(m_own < m_need)
         {
            PromptControl.getInstance().autoDestroyText("转生丹不足，通关远航副本-争夺元神（下）可获得");
            return;
         }
         if(!m_alert)
         {
            _loc3_ = "武魂进行转生后会降到60级，确定要转生吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
            _loc2_.yesLabel = "确认";
            _loc2_.noLabel = "取消";
            _loc2_.checkLabel = "本次登录不再提示";
            _loc2_.checkBoxCallBack = onCheckBoxCallBack;
            _loc2_.yesCallBack = doRebirth;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            doRebirth();
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
      
      private function doRebirth() : void
      {
         Send.sendSoulRebirth(SoulModel.getInstance().curShowSoul.slotId);
      }
      
      public function update() : void
      {
         var _loc1_:Boolean = SoulModel.getInstance().curShowSoul.ball.soulRebirth > 0;
         m_mcRebirth.visible = !_loc1_;
         m_sealPanel.visible = _loc1_;
         if(_loc1_)
         {
            m_sealPanel.update();
         }
         else
         {
            onItemUpdate(null);
         }
      }
      
      public function updateAddPointData(param1:Boolean = true) : void
      {
         m_sealPanel.updateAddPoint(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

