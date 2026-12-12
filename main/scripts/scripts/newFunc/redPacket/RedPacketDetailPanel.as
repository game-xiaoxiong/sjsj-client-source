package newFunc.redPacket
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class RedPacketDetailPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnGoto:SimpleButton;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_btnList:SimpleButton;
      
      private var m_btnSend:SimpleButton;
      
      private var m_txtCount:F_label;
      
      private var m_txtGold:F_label;
      
      private var m_txtGetGold:F_label;
      
      private var m_txtCharge:F_label;
      
      private var m_txtName:F_label;
      
      private var m_rankVec:Vector.<RedPacketLuckGrid>;
      
      private var m_mcRedPacket:MovieClip;
      
      private var m_mcNoRedPacket:MovieClip;
      
      private var m_mcHead:MovieClip;
      
      private var m_vip:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_data:Object;
      
      public function RedPacketDetailPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 374;
         this.m_mainView.y = 10;
         this.m_txtName = new F_label(m_mainView["fla_txtName"]);
         this.m_txtName.textField.mouseEnabled = true;
         this.m_txtName.textField.selectable = false;
         this.m_txtName.textField.addEventListener("click",onShowOption);
         this.m_txtCharge = new F_label(this.m_mainView["fla_txtCharge"]);
         this.m_txtCount = new F_label(this.m_mainView["fla_txtCount"]);
         this.m_txtGold = new F_label(this.m_mainView["fla_txtGold"]);
         this.m_mcRedPacket = this.m_mainView["fla_mcGetGold"];
         this.m_mcNoRedPacket = this.m_mainView["fla_mcLatter"];
         this.m_mcNoRedPacket.visible = false;
         this.m_txtGetGold = new F_label(this.m_mcRedPacket["fla_txtGetGold"]);
         this.m_mcHead = this.m_mainView["fla_mcHead"];
         this.m_mcHead.gotoAndStop(1);
         this.m_rankVec = new Vector.<RedPacketLuckGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_rankVec.push(new RedPacketLuckGrid(_loc1_,this.m_mainView["fla_mcPlayer" + _loc1_]));
            _loc1_++;
         }
         m_vip = m_mainView["fla_mcVip"] as MovieClip;
         m_vip.mouseChildren = false;
         m_vip.mouseEnabled = false;
         m_iconBitmap = new ResetBitmap();
         m_vip.addChild(m_iconBitmap);
         this.updatePanel();
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.playerId;
            _loc2_.name = m_data.playerName;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "RedPacket";
         mainViewClass = "RedPacketDetailPanel";
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         updatePanel();
      }
      
      public function updatePanel() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            m_data = RedPacketControl.getInstance().redPacketObject;
            if(m_data)
            {
               this.m_txtName.htmlText = getPlayerLink(m_data.playerName);
               this.m_mcHead.gotoAndStop(m_data.sex);
               this.m_txtCharge.text = "单笔充值达到" + m_data.charge + "元";
               this.m_txtCount.text = m_data.getCount + "/" + m_data.maxCount;
               this.m_txtGold.text = m_data.getGold + "/" + m_data.maxGold;
               this.m_txtGetGold.text = m_data.myGold.toString();
               this.m_mcRedPacket.visible = m_data.myGold > 0;
               this.m_mcNoRedPacket.visible = m_data.myGold == 0;
               _loc1_ = 0;
               while(_loc1_ < 3)
               {
                  m_rankVec[_loc1_].setData(m_data.list[_loc1_],m_data.getCount == m_data.maxCount);
                  _loc1_++;
               }
               if(m_data.gpLvl > 0)
               {
                  this.m_vip.visible = true;
                  this.m_iconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(m_data.gpLvl));
               }
               else
               {
                  this.m_vip.visible = false;
               }
            }
         }
      }
   }
}

