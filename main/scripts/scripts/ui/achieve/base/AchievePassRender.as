package ui.achieve.base
{
   import cfg.*;
   import control.AchieveControl;
   import control.HintTextControl;
   import control.conquer.ConquerControl;
   import control.data.DataSoulPalace;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.achieveData.AchievePassData;
   import data.hunterSoul.HunterDataModel;
   import data.passData.PassData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.XyTextButton;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.*;
   import wx.collections.*;
   import wx.component.*;
   import wx.core.ISelectable;
   import wx.layout.*;
   
   public class AchievePassRender extends ItemRenderer implements ISelectable
   {
      
      public static var DateArr:Array = ["","周一","周二","周三","周四","周五","周六","周日"];
      
      private var m_passRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_passData:AchievePassData;
      
      private var m_prevButton:XyTextButton;
      
      private var m_nextButton:XyTextButton;
      
      private var m_passDG:DataGroup;
      
      private var m_passId:int;
      
      private var m_passEnter:F_button;
      
      private var m_passEnter2:F_button;
      
      private var m_passName:F_label;
      
      private var m_passDegree:F_label;
      
      private var m_passTime:F_label;
      
      private var m_passLeftTime:F_label;
      
      private var m_timeArr:Array;
      
      private var m_desc:String;
      
      private var m_awardStr:String;
      
      private var m_award:Array;
      
      private var m_money:int;
      
      private var m_exp:int;
      
      private var m_leftTime:int;
      
      private var m_mapType:int;
      
      private var m_selected:Boolean;
      
      private var m_isOpen:int;
      
      public function AchievePassRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new AchievePassRender();
      }
      
      private function initUI() : void
      {
         m_passRender = Global.g_ResourcesManager.getResForDisObj("SJ_PassRender") as MovieClip;
         m_passName = new F_label(m_passRender["fla_textPass"]);
         m_passDegree = new F_label(m_passRender["fla_textDegree"]);
         m_passTime = new F_label(m_passRender["fla_textTime"]);
         m_passEnter = new F_button(m_passRender["fla_btnEnter"]);
         m_passEnter2 = new F_button(m_passRender["fla_btnEnter2"]);
         m_passLeftTime = new F_label(m_passRender["fla_textLeftTime"]);
         m_passRender["fla_mcMask1"].visible = false;
         m_passRender["fla_mcMask2"].visible = false;
         mouseChildren = true;
         addElement(m_passRender);
         invalidateSize();
         initListener();
      }
      
      private function onEnterPassClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PromptMsgCanCallBack = null;
         if(m_mapType == staticCFG.currentFightArea)
         {
            return;
         }
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间中无法跳转");
            return;
         }
         switch(m_mapType - 1)
         {
            case 0:
            case 1:
               break;
            case 2:
               if(GameData.me.slotID == 0)
               {
                  _loc3_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂。","提示",3,null);
                  PromptWindowControl.getInstance().prompt(_loc3_);
                  return;
               }
               HunterDataModel.getInstance().selectedPalaceID = 0;
               ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
               AchieveControl.getInstance().openOrClosePanel();
               break;
            case 3:
               _loc2_ = canEnterPass(900001);
               if(_loc2_ == 1)
               {
                  HintTextControl.getInstance().showMsgById(610);
                  break;
               }
               if(_loc2_ == 2)
               {
                  HintTextControl.getInstance().showMsgByIdArgWithProp(607,["","30"]);
                  break;
               }
               ConquerControl.getInstance().openPanel(false);
               AchieveControl.getInstance().openOrClosePanel();
               break;
            case 4:
               _loc2_ = canEnterPass(601011);
               if(_loc2_ == 1)
               {
                  HintTextControl.getInstance().showMsgById(610);
                  break;
               }
               if(_loc2_ == 2)
               {
                  HintTextControl.getInstance().showMsgByIdArgWithProp(607,["","20"]);
                  break;
               }
               AchieveControl.getInstance().openOrClosePanel();
               break;
            case 5:
               if(GameData.me.slotID == 0)
               {
                  _loc3_ = new PromptMsgCanCallBack("需要有武魂出战方能进入猎魂。","提示",3,null);
                  PromptWindowControl.getInstance().prompt(_loc3_);
                  return;
               }
               DataSoulPalace.getInstance().openCatchSoul();
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               AchieveControl.getInstance().openOrClosePanel();
         }
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_passEnter.addEventListener("click",onEnterPassClickHandler);
         m_passRender.addEventListener("mouseOver",onMouseOver);
         m_passRender.addEventListener("mouseOut",onMouseOut);
         m_passRender.addEventListener("click",onMouseClick);
      }
      
      private function removeListener() : void
      {
         m_passEnter.removeEventListener("click",onEnterPassClickHandler);
         m_passRender.removeEventListener("mouseOver",onMouseOver);
         m_passRender.removeEventListener("mouseOut",onMouseOut);
         m_passRender.removeEventListener("click",onMouseClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_passRender["fla_mcMask1"].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_passRender["fla_mcMask1"].visible = false;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         m_passRender["fla_mcMask2"].visible = true;
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
         m_passRender["fla_mcMask2"].visible = false;
      }
      
      public function getDesc() : String
      {
         return this.m_desc;
      }
      
      public function getAwardGold() : String
      {
         return m_money.toString();
      }
      
      public function getAwardExp() : String
      {
         return m_exp.toString();
      }
      
      public function getAwardItem() : Array
      {
         return this.m_award;
      }
      
      public function remainTime() : int
      {
         return this.m_leftTime;
      }
      
      public function updatePassInfo(param1:AchievePassData) : void
      {
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc9_:Array = null;
         var _loc2_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc3_:String = null;
         var _loc5_:* = null;
         m_passData = param1;
         m_passId = param1.passId;
         m_passName.text = param1.passName;
         m_desc = param1.desc;
         m_awardStr = param1.awardStr;
         m_award = param1.award;
         m_money = param1.money;
         m_exp = param1.exp;
         if(param1.remainTime >= 10000)
         {
            m_passLeftTime.text = "无限次";
         }
         else
         {
            m_passLeftTime.text = param1.remainTime.toString();
         }
         m_passDegree.text = param1.degree.toString();
         m_mapType = param1.mapType;
         if(param1.isOpen == 0)
         {
            m_passEnter.visible = true;
            m_passEnter2.visible = false;
            if(param1.remainTime <= 0)
            {
               m_passEnter.enabled = false;
            }
         }
         else
         {
            m_passEnter.visible = false;
            m_passEnter2.visible = true;
            mouseChildren = true;
         }
         if(param1.isSelected == true)
         {
            m_passRender["fla_mcMask2"].visible = true;
         }
         else
         {
            m_passRender["fla_mcMask2"].visible = false;
         }
         m_passTime.text = "";
         m_timeArr = param1.openTime.split(";");
         if(m_timeArr.length == 1)
         {
            m_passTime.text = "全天开放";
         }
         else
         {
            _loc8_ = 0;
            while(_loc8_ < m_timeArr.length)
            {
               _loc4_ = m_timeArr[_loc8_].split(",");
               _loc9_ = m_timeArr[_loc8_ + 1].split(",");
               _loc6_ = DateArr[_loc4_[0]];
               _loc7_ = DateArr[_loc4_[1]];
               if(_loc6_ == _loc7_)
               {
                  _loc2_ = _loc6_;
               }
               else
               {
                  _loc2_ = _loc6_ + "至" + _loc7_ + " ";
               }
               _loc3_ = "";
               if(int(_loc9_[0]) / 100 >= 10)
               {
                  _loc3_ += int(_loc9_[0]) / 100;
               }
               else
               {
                  _loc3_ = _loc3_ + "0" + int(_loc9_[0]) / 100;
               }
               _loc3_ += ":";
               if(int(_loc9_[0]) % 100 >= 10)
               {
                  _loc3_ += int(_loc9_[0]) % 100;
               }
               else
               {
                  _loc3_ = _loc3_ + "0" + int(_loc9_[0]) % 100;
               }
               _loc3_ += "至";
               if(int(_loc9_[1]) / 100 >= 10)
               {
                  _loc3_ += int(_loc9_[1]) / 100;
               }
               else
               {
                  _loc3_ = _loc3_ + "0" + int(_loc9_[1]) / 100;
               }
               _loc3_ += ":";
               if(int(_loc9_[1]) % 100 >= 10)
               {
                  _loc3_ += int(_loc9_[1]) % 100;
               }
               else
               {
                  _loc3_ = _loc3_ + "0" + int(_loc9_[1]) % 100;
               }
               _loc2_ = _loc2_ + _loc3_ + "\n";
               m_passTime.text += _loc2_;
               _loc8_ += 2;
            }
         }
      }
      
      override public function get data() : Object
      {
         return m_passData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_passData = param1 as AchievePassData;
         updatePassInfo(m_passData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_passRender)
         {
            return;
         }
         measuredHeight = m_passRender.height + 2;
         measuredWidth = m_passRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      private function canEnterPass(param1:int) : int
      {
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(param1);
         if(_loc2_ >= _loc3_.cycleCount)
         {
            return 1;
         }
         if(GameData.me.level < _loc3_.lvS)
         {
            return 2;
         }
         return 0;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

