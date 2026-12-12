package func.weddingSnow.ui.snowIsland
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.clientClue.ClientClueConfigData;
   import func.clientClue.ClientClueConfigDataItem;
   import func.clientClue.ClientClueControl;
   import func.clientClue.ClientClueData;
   import func.clientClue.protocal.ClientClueSend;
   import func.weddingSnow.WeddingSnowControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class WeddingClueItem extends CommonSubUI
   {
      
      private var m_mcShine:MovieClip;
      
      private var m_btnClickItem:SimpleButton;
      
      private var m_txtClue:F_label;
      
      private var m_mcRoll:MovieClip;
      
      private var m_funcData:ClientClueData;
      
      private var m_mcGift:MovieClip;
      
      private var m_cfgData:ClientClueConfigDataItem;
      
      private var m_dataItem:Object;
      
      public function WeddingClueItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcShine = m_content["fla_mcShine"];
         m_btnClickItem = m_content["fla_mcClickItem"]["fla_btn"];
         m_txtClue = new F_label(m_content["fla_mcClickItem"]["fla_txtClue"]);
         m_mcRoll = m_content["fla_mcClickItem"];
         m_funcData = ClientClueControl.getInstance().funcData;
         m_content.addEventListener("rollOver",onMouseOver);
         m_content.addEventListener("rollOut",onMouseOut);
         m_btnClickItem.addEventListener("click",onClick);
         m_mcGift = m_content["fla_mcClickItem"]["fla_mcGift"];
         m_mcGift.visible = false;
         m_mcGift.mouseChildre = false;
         m_mcGift.mouseEnabled = false;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(m_dataItem == null)
         {
            TweenUtil.tweenTo(m_mcRoll,0.6,{"y":73});
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_dataItem == null)
         {
            ClientClueSend.request_clue_find();
         }
         else if(m_dataItem["step"] > m_cfgData.stepTypeArr.length)
         {
            ClientClueControl.getInstance().curRewardClue = m_dataItem["id"];
            ClientClueSend.request_clue_reward(m_dataItem["id"]);
         }
         else
         {
            m_funcData.curIndex = cfgIndex - 1;
            WeddingSnowControl.getInstance().openPanel(10);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_dataItem == null)
         {
            TweenUtil.tweenTo(m_mcRoll,0.6,{"y":-13});
         }
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         m_mcGift.visible = false;
         m_dataItem = m_funcData.showClueStatus[m_cfgIndex - 1];
         if(m_dataItem)
         {
            _loc1_ = int(m_dataItem["id"]);
            m_cfgData = ClientClueConfigData.getInstance().getItem(_loc1_);
            m_txtClue.text = "线索" + m_cfgData.id.toString();
            m_mcRoll.y = -13;
            m_content.removeEventListener("rollOver",onMouseOver);
            m_content.removeEventListener("rollOut",onMouseOut);
            if(m_dataItem["step"] > m_cfgData.stepTypeArr.length)
            {
               m_txtClue.text = "领奖";
               m_mcGift.visible = true;
            }
         }
         else
         {
            m_txtClue.text = "获得线索";
            m_mcRoll.y = 73;
            m_content.addEventListener("rollOver",onMouseOver);
            m_content.addEventListener("rollOut",onMouseOut);
         }
      }
   }
}

