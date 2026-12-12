package newFunc.auction
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.teamRank.CampRankControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class AuctionShareGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtStatus:F_label;
      
      private var m_mcStatus:MovieClip;
      
      private var m_txtShareCount:F_label;
      
      private var m_txtExpectCount:F_label;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_mcShare:MovieClip;
      
      private var m_mcExpect:MovieClip;
      
      private var m_mcActivity:MovieClip;
      
      private var m_data:ShareMoneyData;
      
      private var m_xmlObj:Object;
      
      private var m_index:int;
      
      private var m_txtOpenTime:F_label;
      
      public function AuctionShareGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtActivityName"]);
         m_txtStatus = new F_label(m_content["fla_txtStatus"]);
         m_txtOpenTime = new F_label(m_content["fla_txtOpenTime"]);
         m_mcStatus = m_content["fla_mcStatus"];
         m_mcStatus.gotoAndStop(1);
         m_mcGet = m_content["fla_mcGet"];
         m_mcGet.visible = false;
         m_mcShare = m_content["fla_mcShare"];
         m_mcExpect = m_content["fla_mcExpect"];
         m_mcExpect.visible = false;
         m_mcActivity = m_content["fla_mcActivity"];
         m_mcActivity.gotoAndStop(1);
         m_txtShareCount = new F_label(m_mcShare["fla_txtShareCount"]);
         m_txtExpectCount = new F_label(m_mcExpect["fla_txtExpectMoney"]);
         m_btnGo = m_content["fla_btnGo"] as SimpleButton;
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         m_btnGet.visible = false;
         m_btnGo.visible = false;
         this.m_btnGo.addEventListener("click",onClickGo);
         this.m_btnGet.addEventListener("click",onClickGet);
      }
      
      private function onClickGo(param1:MouseEvent) : void
      {
      }
      
      private function onClickGet(param1:MouseEvent) : void
      {
         if(this.m_data.hasShared)
         {
            PromptControl.getInstance().autoDestroyText("分红已领取");
            return;
         }
         if(this.m_data.shareMoney == 0)
         {
            PromptControl.getInstance().autoDestroyText("没有可领取的分红金额");
            return;
         }
         AuctionSend.sendGetShareData(this.m_data.id);
      }
      
      public function setData(param1:int) : void
      {
         m_xmlObj = CampRankControl.getInstance().getPassCfg(this.m_index + 1);
         if(m_xmlObj)
         {
            this.m_content.visible = true;
            m_data = AuctionControl.getInstance().getShareData(int(m_xmlObj["PassId"]));
            if(m_data)
            {
               this.m_mcExpect.visible = m_data.minMoney > 0 && m_data.shareMoney == 0;
               this.m_mcShare.visible = m_data.shareMoney > 0;
               this.m_mcGet.visible = m_data.hasShared;
               this.m_txtExpectCount.text = m_data.minMoney + "-" + m_data.maxMoney;
               this.m_txtShareCount.text = m_data.shareMoney.toString();
               this.m_btnGet.visible = m_data.shareMoney > 0 && !m_data.hasShared;
               this.m_btnGet.visible = !m_data.hasShared;
               if(m_data.shareMoney > 0)
               {
                  this.m_btnGet.filters = null;
               }
               else
               {
                  this.m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
               }
               m_txtStatus.text = "";
               switch(m_data.status)
               {
                  case 0:
                     m_txtStatus.text = "分红时间：22:00";
                     break;
                  case 1:
                     m_txtStatus.text = "拍卖中";
                     break;
                  case 2:
                     m_txtStatus.text = "未参与";
               }
               this.m_mcStatus.gotoAndStop(m_data.status + 1);
               m_txtOpenTime.visible = false;
            }
            else
            {
               this.m_mcExpect.visible = false;
               this.m_mcShare.visible = false;
               this.m_btnGet.visible = false;
               this.m_mcGet.visible = false;
               this.m_btnGo.visible = false;
               m_txtStatus.text = "";
               m_txtOpenTime.text = m_xmlObj["Time"] + "开启";
            }
            this.m_mcActivity.gotoAndStop(this.m_index + 1);
            this.m_txtName.text = m_xmlObj["Name"];
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

