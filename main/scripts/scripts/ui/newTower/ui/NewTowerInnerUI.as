package ui.newTower.ui
{
   import cfg.Global;
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import ui.commonComponent.CommonSubUI;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerData;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class NewTowerInnerUI extends CommonSubUI
   {
      
      public static const CLIMB_TOWER_END:String = "climbTowerEnd";
      
      public static const CLIMB_TOWER_STEP:String = "climbTowerStep";
      
      private var m_srcFloor:int = 1;
      
      private var m_avatarUI:NewTowerAvatarUI;
      
      private var m_footPrintVec:Vector.<FootPrintUI> = new Vector.<FootPrintUI>();
      
      private var m_letterVec:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var m_secretMsg:String = "zhiyouxinhuaiduigaochudekongju,cainengwanzhengdetihuidaogaochudemeili";
      
      private var m_desFloor:int;
      
      private var m_leftOrRight:int = 1;
      
      private var m_letterOffset:int = 0;
      
      private var m_startLetterIndex:int;
      
      private var m_newTowerShadow:NewTowerShadow;
      
      private var m_nextFloor:int;
      
      private var m_curFloor:int;
      
      private var m_headPosMap:Array = [{
         "x":105,
         "y":1208
      },{
         "x":183,
         "y":1191
      },{
         "x":214,
         "y":1167
      },{
         "x":242,
         "y":1167
      },{
         "x":271,
         "y":1169
      },{
         "x":302,
         "y":1168
      },{
         "x":331,
         "y":1148
      },{
         "x":304,
         "y":1126
      },{
         "x":275,
         "y":1104
      },{
         "x":328,
         "y":1080
      },{
         "x":269,
         "y":1053
      },{
         "x":238,
         "y":1053
      },{
         "x":209,
         "y":1054
      },{
         "x":179,
         "y":1054
      },{
         "x":148,
         "y":1054
      },{
         "x":117,
         "y":1032
      },{
         "x":149,
         "y":1013
      },{
         "x":180,
         "y":989
      },{
         "x":146,
         "y":964
      },{
         "x":120,
         "y":922
      },{
         "x":185,
         "y":903
      },{
         "x":212,
         "y":879
      },{
         "x":242,
         "y":880
      },{
         "x":270,
         "y":881
      },{
         "x":301,
         "y":880
      },{
         "x":332,
         "y":859
      },{
         "x":303,
         "y":835
      },{
         "x":272,
         "y":813
      },{
         "x":302,
         "y":792
      },{
         "x":357,
         "y":764
      },{
         "x":300,
         "y":736
      },{
         "x":270,
         "y":737
      },{
         "x":240,
         "y":738
      },{
         "x":209,
         "y":742
      },{
         "x":178,
         "y":743
      },{
         "x":146,
         "y":718
      },{
         "x":178,
         "y":697
      },{
         "x":207,
         "y":673
      },{
         "x":178,
         "y":651
      },{
         "x":117,
         "y":627
      },{
         "x":183,
         "y":603
      },{
         "x":209,
         "y":581
      },{
         "x":241,
         "y":581
      },{
         "x":270,
         "y":581
      },{
         "x":298,
         "y":581
      },{
         "x":331,
         "y":560
      },{
         "x":300,
         "y":536
      },{
         "x":275,
         "y":511
      },{
         "x":302,
         "y":492
      },{
         "x":357,
         "y":463
      },{
         "x":294,
         "y":441
      },{
         "x":265,
         "y":441
      },{
         "x":235,
         "y":444
      },{
         "x":205,
         "y":443
      },{
         "x":174,
         "y":444
      },{
         "x":146,
         "y":420
      },{
         "x":176,
         "y":400
      },{
         "x":205,
         "y":376
      },{
         "x":174,
         "y":354
      },{
         "x":120,
         "y":327
      },{
         "x":183,
         "y":301
      },{
         "x":212,
         "y":280
      },{
         "x":241,
         "y":281
      },{
         "x":270,
         "y":280
      },{
         "x":300,
         "y":281
      },{
         "x":331,
         "y":257
      },{
         "x":300,
         "y":234
      },{
         "x":275,
         "y":214
      },{
         "x":300,
         "y":189
      },{
         "x":355,
         "y":159
      }];
      
      private var m_mouseOy:Number;
      
      private var m_Oy:Number;
      
      private var m_mouseDown:Boolean = false;
      
      private var m_canDrag:Boolean = true;
      
      private var m_overCount:int;
      
      public function NewTowerInnerUI(param1:MovieClip, param2:UIComponent, param3:int = 0)
      {
         super(param1,param2,param3);
         m_newTowerShadow = new NewTowerShadow();
         m_avatarUI = new NewTowerAvatarUI(m_content["fla_mcAvatar"],param2);
         m_content.addEventListener("mouseDown",onMouseDown);
         m_content.addEventListener("mouseUp",onMouseUp);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         m_mouseDown = false;
         m_content.removeEventListener("mouseMove",onMouseMove);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_mouseDown = false;
         m_content.removeEventListener("mouseMove",onMouseMove);
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(!m_canDrag)
         {
            return;
         }
         m_mouseDown = true;
         m_Oy = m_content.y;
         m_mouseOy = param1.stageY;
         m_content.addEventListener("mouseMove",onMouseMove);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         if(m_Oy + param1.stageY - m_mouseOy < -690)
         {
            return;
         }
         if(m_Oy + param1.stageY - m_mouseOy > 22)
         {
            return;
         }
         m_content.y = m_Oy + param1.stageY - m_mouseOy;
      }
      
      public function get curFloor() : int
      {
         return m_nextFloor - 1;
      }
      
      private function getHeadPointByFloor(param1:int) : Point
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param1 > m_headPosMap.length)
         {
            param1 = int(m_headPosMap.length);
         }
         var _loc2_:Object = m_headPosMap[param1 - 1];
         return new Point(_loc2_["x"],_loc2_["y"]);
      }
      
      public function moveHead(param1:int, param2:int) : void
      {
         m_canDrag = false;
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param2 > 70)
         {
            param2 = 70;
         }
         if(param1 < 29)
         {
            m_content.y = -690;
         }
         else if(param1 < 57)
         {
            m_content.y = -300;
         }
         else
         {
            m_content.y = 22;
         }
         m_nextFloor = param1;
         m_desFloor = param2;
         var _loc3_:Point = getHeadPointByFloor(param1);
         m_avatarUI.x = _loc3_.x;
         m_avatarUI.y = _loc3_.y;
         if(m_footPrintVec.length > 0)
         {
            m_footPrintVec[m_footPrintVec.length - 1].hideFootPrint();
         }
         moveHeadByStep();
      }
      
      private function addLetterFootPrint(param1:int) : void
      {
         var _loc2_:MovieClip = createNewLetter();
         var _loc3_:F_label = new F_label(_loc2_["fla_txtLetter"]);
         _loc3_.bold = true;
         _loc3_.text = m_secretMsg.charAt(param1 - 1);
         _loc2_.x = getHeadPointByFloor(param1).x;
         _loc2_.y = getHeadPointByFloor(param1).y;
         _loc2_.alpha = 0;
         _loc2_.addEventListener("mouseOver",onStartShowLetter);
         _loc2_.addEventListener("mouseOut",onOverShowLetter);
         var _loc4_:int = m_content.getChildIndex(m_avatarUI.content);
         m_content.addChild(_loc2_);
         m_content.swapChildren(m_avatarUI.content,_loc2_);
         m_letterVec.push(_loc2_);
      }
      
      protected function onOverShowLetter(param1:MouseEvent) : void
      {
      }
      
      private function hideLetter() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < m_letterVec.length)
         {
            _loc2_ = m_letterVec[_loc3_];
            if(_loc2_.alpha != 0)
            {
               if(_loc2_.alpha < 0.2)
               {
                  _loc2_.alpha = 0;
               }
               else
               {
                  _loc2_.alpha -= 0.2;
               }
               _loc1_ = true;
            }
            _loc3_++;
         }
         if(!_loc1_)
         {
            TimeManage.getInstance().remove(hideLetter);
         }
      }
      
      private function onStartShowLetter(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         m_overCount = m_overCount + 1;
         m_startLetterIndex = m_letterVec.indexOf(param1.currentTarget as MovieClip);
         _loc4_ = 0;
         while(_loc4_ < m_letterVec.length)
         {
            _loc2_ = m_letterVec[_loc4_];
            if(_loc4_ <= m_startLetterIndex + 5 && _loc4_ >= m_startLetterIndex - 5)
            {
               _loc3_ = Math.abs(_loc4_ - m_startLetterIndex);
               TweenUtil.tweenTo(_loc2_,0.8,{"alpha":1 - _loc3_ * 0.2});
            }
            else if(_loc2_.alpha != 0)
            {
               TweenUtil.tweenTo(_loc2_,0.8,{"alpha":0});
            }
            _loc4_++;
         }
      }
      
      private function showLetter() : void
      {
         var _loc1_:MovieClip = null;
         if(m_startLetterIndex - m_letterOffset >= 0)
         {
            _loc1_ = m_letterVec[m_startLetterIndex - m_letterOffset] as MovieClip;
            TweenUtil.tweenTo(_loc1_,0.8,{"alpha":1 - 0.2 * m_letterOffset});
         }
         if(m_startLetterIndex + m_letterOffset < m_letterVec.length)
         {
            _loc1_ = m_letterVec[m_startLetterIndex + m_letterOffset] as MovieClip;
            TweenUtil.tweenTo(_loc1_,0.8,{"alpha":1 - 0.2 * m_letterOffset});
         }
         if(m_startLetterIndex - m_letterOffset <= 0 && m_startLetterIndex + m_letterOffset >= m_letterVec.length)
         {
            TimeManage.getInstance().remove(showLetter);
         }
         m_letterOffset = m_letterOffset + 1;
      }
      
      private function createNewLetter() : MovieClip
      {
         return Global.g_ResourcesManager.getResForDisObj("NewTower_Letter") as MovieClip;
      }
      
      private function showFootPrint() : void
      {
         var _loc1_:MovieClip = createNewFootPrint();
         var _loc2_:FootPrintUI = new FootPrintUI(_loc1_,m_parentPanel);
         _loc2_.x = m_avatarUI.x;
         _loc2_.y = m_avatarUI.y;
         var _loc3_:Point = getHeadPointByFloor(m_nextFloor);
         var _loc4_:Number = Math.atan(-(_loc3_.y - _loc2_.y) / (_loc3_.x - _loc2_.x)) * 180 / 3.141592653589793;
         if(_loc3_.x - _loc2_.x < 0)
         {
            _loc4_ = 180 + _loc4_;
         }
         trace(Math.abs(_loc3_.y - _loc2_.y) + "," + _loc4_);
         _loc2_.rotate(-_loc4_);
         var _loc5_:int = m_content.getChildIndex(m_avatarUI.content);
         m_content.addChild(_loc2_.content);
         m_content.swapChildren(m_avatarUI.content,_loc2_.content);
         m_leftOrRight *= -1;
         if(m_nextFloor > m_desFloor)
         {
            _loc2_.startShowLeftOrRight(m_leftOrRight,true);
         }
         else
         {
            _loc2_.startShowLeftOrRight(m_leftOrRight);
         }
         m_footPrintVec.push(_loc2_);
      }
      
      private function moveHeadByStep(param1:Object = null) : void
      {
         if(m_nextFloor > m_desFloor)
         {
            m_canDrag = true;
            this.dispatchEvent(new Event("climbTowerEnd"));
            if(m_desFloor == NewTowerControl.getInstance().funcData.lastFloor + 1)
            {
               m_avatarUI.showFight();
            }
            return;
         }
         if(m_nextFloor == 1)
         {
            m_content.y = -690;
         }
         if(m_nextFloor == 29)
         {
            TweenUtil.tweenTo(m_content,3,{"y":-300});
         }
         if(m_nextFloor == 57)
         {
            TweenUtil.tweenTo(m_content,3,{"y":22});
         }
         m_avatarUI.hideFight();
         var _loc2_:Point = getHeadPointByFloor(m_nextFloor);
         var _loc3_:Number = 0.3 * CommonUtils.countDistance(getHeadPointByFloor(m_nextFloor - 1),_loc2_) / 30;
         TweenUtil.tweenTo(m_avatarUI,_loc3_,{
            "x":_loc2_.x,
            "y":_loc2_.y,
            "onComplete":moveHeadByStep
         });
         m_nextFloor = m_nextFloor + 1;
         this.dispatchEvent(new Event("climbTowerStep"));
      }
      
      private function createNewFootPrint() : MovieClip
      {
         return Global.g_ResourcesManager.getResForDisObj("NewTower_FootPrint_Mc") as MovieClip;
      }
      
      public function updateLetterFoot() : void
      {
         var _loc3_:int = 0;
         var _loc1_:NewTowerData = NewTowerControl.getInstance().funcData;
         var _loc2_:int = _loc1_.historyMax;
         while(_loc2_ < m_letterVec.length)
         {
            m_letterVec.pop();
         }
         _loc3_ = m_letterVec.length + 1;
         while(_loc3_ <= _loc2_)
         {
            addLetterFootPrint(_loc3_);
            _loc3_++;
         }
      }
      
      public function updateShadow(param1:int) : void
      {
         m_newTowerShadow.update(param1);
      }
   }
}

