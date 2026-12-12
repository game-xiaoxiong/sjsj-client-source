package func.ThirteenHours.TimeTravelCorridor
{
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import func.ThirteenHours.ThirteenHoursControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class TimeTravelCorridorPanel extends CommonWindow
   {
      
      private var m_mcMap:MovieClip;
      
      private var m_attrVec:Vector.<TextField>;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_soulVec:Vector.<AvatarItem>;
      
      private var m_pointVec:Vector.<PointItem>;
      
      private var m_line1Vec:Vector.<MovieClip>;
      
      private var m_line2Vec:Vector.<MovieClip>;
      
      private var m_line3Vec:Vector.<MovieClip>;
      
      private var m_linebrachVec:Vector.<MovieClip>;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_txtRound:TextField;
      
      private var m_txtTimeScore:TextField;
      
      private var m_mcPointStart:MovieClip;
      
      private var m_mcPointStartJT:MovieClip;
      
      private var m_mcPointEnd:MovieClip;
      
      private var m_mcPointEndType:MovieClip;
      
      private var m_mcPointEndJT:MovieClip;
      
      private var m_btnReset:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      public function TimeTravelCorridorPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         super.abs_initChildrenName();
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n<font color=\'#00FF00\'>1.</font>时空回廊每天可通关一次，击败BOSS后才能获得战利品\n\n<font color=\'#00FF00\'>2.</font>点击重置按钮可重置当前关卡进度，重置后将清空时空币及加成\n\n<font color=\'#00FF00\'>3.</font>每场战斗后武魂将继承剩余血量进入下一场战斗\n\n<font color=\'#00FF00\'>4.</font>节点选择具有单向性。选择下一节点前进后，无法返回先前节点或同列的其他节点\n\n<font color=\'#00FF00\'>tips:</font>系统会按照设置调整出战武魂，若进入副本失败，请把背包留个空格，重新尝试进入副本或者手动调整出战";
         m_mcMap = m_mainView["fla_mcMap"];
         m_mcMap.gotoAndStop(1);
         m_mcMap.addEventListener("mouseOut",onMouseOut);
         m_mcMap.addEventListener("mouseUp",onMouseUp);
         m_mcMap.addEventListener("mouseDown",onMouseDown);
         m_txtRound = m_mainView["fla_txtRoundCount"];
         m_txtTimeScore = m_mainView["fla_txtTimeScore"];
         var _loc3_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         var _loc1_:Array = [];
         _loc1_ = CommonUtils.readRewardArrFromXML(_loc3_["PassLineReward"]);
         m_rewardVec = new Vector.<F_absGrid>();
         m_soulVec = new Vector.<AvatarItem>();
         m_attrVec = new Vector.<TextField>();
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            if(_loc4_ < 4)
            {
               _loc2_ = _loc1_[_loc4_];
               m_rewardVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc4_]));
               m_rewardVec[_loc4_].addOrUpdateIcon(_loc2_);
               m_soulVec.push(new AvatarItem(m_mainView["fla_mcItem" + _loc4_],_loc4_,1));
            }
            m_attrVec.push(m_mainView["fla_txtAttr" + _loc4_]);
            _loc4_++;
         }
         m_pointVec = new Vector.<PointItem>();
         _loc6_ = 1;
         while(_loc6_ <= 3)
         {
            _loc7_ = 1;
            while(_loc7_ <= 6)
            {
               m_pointVec.push(new PointItem(m_mcMap["fla_mcPoint" + _loc6_ + _loc7_],_loc6_,_loc7_));
               _loc7_++;
            }
            _loc6_++;
         }
         m_mcPointStart = m_mcMap["fla_mcPoint0"];
         m_mcPointStartJT = m_mcPointStart["fla_mcJianTou"];
         m_mcPointEnd = m_mcMap["fla_mcPoint4"];
         m_mcPointEndType = m_mcPointEnd["fla_mcPointType"];
         m_mcPointEndType.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcPointEndType.gotoAndStop(8);
         m_mcPointEndJT = m_mcPointEnd["fla_mcJianTou"];
         m_mcPointEndJT.visible = false;
         m_mcPointEnd.addEventListener("mouseOver",onMouseOverPoint);
         m_mcPointEnd.addEventListener("mouseOut",onMouseOutPoint);
         m_mcPointEnd.addEventListener("click",onEnd);
         m_line1Vec = new Vector.<MovieClip>();
         m_line2Vec = new Vector.<MovieClip>();
         m_line3Vec = new Vector.<MovieClip>();
         m_linebrachVec = new Vector.<MovieClip>();
         _loc5_ = 0;
         while(_loc5_ < 12)
         {
            m_line1Vec.push(m_mcMap["fla_mcLine1" + _loc5_]);
            m_line1Vec[_loc5_].gotoAndStop(1);
            m_line3Vec.push(m_mcMap["fla_mcLine3" + _loc5_]);
            m_line3Vec[_loc5_].gotoAndStop(1);
            m_line2Vec.push(m_mcMap["fla_mcLine2" + _loc5_]);
            m_line2Vec[_loc5_].gotoAndStop(1);
            _loc5_++;
         }
         m_btnReset = m_mainView["fla_btnReset"];
         m_btnReset.addEventListener("click",onReset);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcMap.stopDrag();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_mcMap.stopDrag();
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_mcMap.startDrag(false,new Rectangle(-200,158,1100,0));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeTravelCorridor";
         mainViewClass = "SJ_TimeTravelCorridor_Map";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function ResetData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec[_loc1_].resetData();
            _loc1_++;
         }
         this.resetLineView();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = 0;
         _loc5_ = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc6_:Array = TimeTravelCorridorControl.getInstance().m_alertList;
         if(_loc6_.length > 0 && _loc6_[0] != 0)
         {
            TimeTravelCorridorControl.getInstance().openBuffPanel(_loc6_[0],_loc6_[1],_loc6_[2]);
         }
         this.updateBuffData();
         m_txtRound.text = "当前波数：" + TimeTravelCorridorControl.getInstance().m_curPosition + "/7";
         m_txtTimeScore.text = "时空币：" + TimeTravelCorridorControl.getInstance().m_timeScore;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_soulVec[_loc4_].update();
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 18)
         {
            m_pointVec[_loc5_].update();
            _loc5_++;
         }
         m_mcPointStartJT.visible = TimeTravelCorridorControl.getInstance().m_curPosition == 0;
         m_mcPointEndJT.visible = TimeTravelCorridorControl.getInstance().m_curPosition == 7;
         if(TimeTravelCorridorControl.getInstance().m_curPosition == 7 && TimeTravelCorridorControl.getInstance().m_curPointState == 1)
         {
            m_mcPointEndType.filters = null;
         }
         else
         {
            m_mcPointEndType.filters = ColorTool.FILTER_GREY_COLOR;
         }
         var _loc2_:Array = TimeTravelCorridorControl.getInstance().m_eventList;
         var _loc1_:Array = [];
         var _loc3_:Array = [];
         if(_loc2_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc1_ = _loc2_[_loc4_];
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  if(_loc1_[_loc5_][1] == 1)
                  {
                     _loc3_.push([_loc4_ + 1,_loc5_ + 1,_loc1_[_loc5_][0]]);
                  }
                  _loc5_++;
               }
               _loc4_++;
            }
            this.getActionLineView(_loc3_);
         }
      }
      
      private function getActionLineView(param1:Array) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc2_:String = null;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         _loc4_ = 0;
         _loc5_ = null;
         _loc4_ = 0;
         _loc5_ = null;
         _loc4_ = 0;
         _loc5_ = null;
         _loc5_ = null;
         if(param1.length <= 0)
         {
            return;
         }
         var _loc7_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc10_ = 0;
            while(_loc10_ < param1.length - _loc9_ - 1)
            {
               if(param1[_loc10_][1] > param1[_loc10_ + 1][1])
               {
                  _loc3_ = param1[_loc10_];
                  param1[_loc10_] = param1[_loc10_ + 1];
                  param1[_loc10_ + 1] = _loc3_;
               }
               _loc10_++;
            }
            _loc9_++;
         }
         _loc7_ = param1;
         if(_loc7_[0][0] == 1 && _loc7_[0][2] != 6)
         {
            m_line1Vec[0].gotoAndStop(2);
         }
         if(_loc7_[0][0] == 2 && _loc7_[0][2] != 6)
         {
            m_line2Vec[0].gotoAndStop(2);
         }
         if(_loc7_[0][0] == 3 && _loc7_[0][2] != 6)
         {
            m_line3Vec[0].gotoAndStop(2);
         }
         var _loc8_:Array = [];
         _loc11_ = 0;
         while(_loc11_ < _loc7_.length - 1)
         {
            _loc12_ = _loc7_[_loc11_][0];
            _loc2_ = _loc7_[_loc11_ + 1][0];
            _loc6_ = _loc12_ + _loc2_;
            _loc8_.push(_loc6_);
            if(_loc7_[_loc11_][0] == 1 || _loc7_[_loc11_][0] == 3)
            {
               if(_loc7_[_loc11_][0] == _loc7_[_loc11_ + 1][0])
               {
                  _loc4_ = (_loc7_[_loc11_][1] - 1) * 2 + 1;
                  _loc5_ = m_mcMap["fla_mcLine" + _loc7_[_loc11_][0] + _loc4_] as MovieClip;
                  _loc5_.gotoAndStop(2);
               }
               else if(int(_loc7_[_loc11_ + 1][1] - _loc7_[_loc11_][1]) == 1)
               {
                  _loc4_ = (_loc7_[_loc11_][1] - 1) * 2 + 2;
                  _loc5_ = m_mcMap["fla_mcLine" + _loc7_[_loc11_][0] + _loc4_] as MovieClip;
                  _loc5_.gotoAndStop(2);
               }
            }
            if(_loc7_[_loc11_][0] == 2 && _loc7_[_loc11_][1] < 6)
            {
               if(_loc7_[_loc11_][0] > _loc7_[_loc11_ + 1][0])
               {
                  _loc4_ = (_loc7_[_loc11_][1] - 1) * 2 + 1;
                  _loc5_ = m_mcMap["fla_mcLine" + _loc7_[_loc11_][0] + _loc4_] as MovieClip;
                  _loc5_.gotoAndStop(2);
               }
               else
               {
                  _loc4_ = (_loc7_[_loc11_][1] - 1) * 2 + 2;
                  _loc5_ = m_mcMap["fla_mcLine" + _loc7_[_loc11_][0] + _loc4_] as MovieClip;
                  _loc5_.gotoAndStop(2);
               }
            }
            if(TimeTravelCorridorControl.getInstance().m_curPosition == 7 && TimeTravelCorridorControl.getInstance().m_curPointState == 1)
            {
               _loc5_ = m_mcMap["fla_mcLine" + _loc7_[_loc7_.length - 1][0] + "11"] as MovieClip;
               _loc5_.gotoAndStop(2);
            }
            _loc11_++;
         }
         trace("");
      }
      
      private function resetLineView() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            m_line1Vec[_loc1_].gotoAndStop(1);
            m_line2Vec[_loc1_].gotoAndStop(1);
            m_line3Vec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      private function updateBuffData() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = TimeTravelCorridorControl.getInstance().m_buffList;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_attrVec[_loc2_].text = "+0";
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc2_ + 1 == _loc1_[_loc3_][0])
               {
                  m_attrVec[_loc2_].text = "+" + _loc1_[_loc3_][1];
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      private function onMouseOverPoint(param1:MouseEvent) : void
      {
         m_mcPointEnd.filters = filter;
      }
      
      private function onMouseOutPoint(param1:MouseEvent) : void
      {
         m_mcPointEnd.filters = null;
      }
      
      private function onEnd(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requestEnterPoint(4,7);
      }
      
      private function onReset(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("确认重置吗？重置后，当前关卡进度、时空币以及buff加成将被清空","提示",4);
         _loc2_.yesCallBack = request;
         _loc2_.tipContent = "tips:当日挑战通关后无法再进行重置";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function request() : void
      {
         TimeTravelCorridorSend.requsetReset();
      }
   }
}

