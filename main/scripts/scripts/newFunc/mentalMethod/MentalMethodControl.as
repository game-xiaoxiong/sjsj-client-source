package newFunc.mentalMethod
{
   import animation.ITween;
   import control.TweenControl;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import ui.soul.detailAttr.SoulDetailAttrControl;
   
   public class MentalMethodControl implements ITween
   {
      
      private static var m_instance:MentalMethodControl;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var materialList:Array = [];
      
      public var mentalMethodList:Array = [];
      
      public var selectSlot:int;
      
      public var orangeProtect:int = 0;
      
      public var purpleProtect:int = 0;
      
      public var exploitCount:int = 0;
      
      public var strenThenOneClick:int = 0;
      
      public var isBatchResolve:Boolean;
      
      public var selectData:MentalMethodData;
      
      private var m_panel:MentalMethodPanel;
      
      public var m_deltaTime:int = 0;
      
      public var _isUpState:Boolean = false;
      
      public var _currentSoulData:SoulSlotData;
      
      public var _currentAction:int;
      
      private var m_stopPanel:StopStrenthenMask;
      
      private var m_composePanel:StrenthenComposePanel;
      
      private var m_wenzhangSplitPanel:StrenthenSplitPanel;
      
      private var m_composeYishiPanel:MiaoComposePanel;
      
      private var m_exchangeFairRacePanel:FairRaceExchangePanel;
      
      public function MentalMethodControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : MentalMethodControl
      {
         if(!m_instance)
         {
            m_instance = new MentalMethodControl();
         }
         return m_instance;
      }
      
      public function openPanel(param1:int = 1, param2:int = 1) : void
      {
         if(!m_panel)
         {
            m_panel = new MentalMethodPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.initState(param1,param2);
            m_panel.show();
         }
         MentalMethodSend.requestMentalMethodData();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function update() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refreshView();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         _currentSoulData = SoulModel.getInstance().curShowSoul;
         if(_isUpState && _currentAction != 2)
         {
            this.openStopStrenthenPanel();
            m_deltaTime += param1;
            frameCount = frameCount + 1;
            frameTime += 33;
            if(frameTime >= 500 || !needWait)
            {
               frameTime = 0;
               if(m_deltaTime >= 500)
               {
                  MentalMethodSend.sendStrenthenMentalMehtod(_currentSoulData.slotId,_currentSoulData.itemId,selectSlot,_currentAction);
               }
            }
         }
         else
         {
            this.closeStopStrenPanel();
         }
      }
      
      public function openStopStrenthenPanel() : void
      {
         if(!m_stopPanel)
         {
            m_stopPanel = new StopStrenthenMask();
         }
         if(!m_stopPanel.isPopUp)
         {
            m_stopPanel.show();
         }
      }
      
      public function closeStopStrenPanel() : void
      {
         if(m_stopPanel)
         {
            m_stopPanel.hide();
         }
      }
      
      public function closeShowCut() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.closeShowCut();
         }
      }
      
      public function openComposePanel(param1:PropBaseData) : void
      {
         if(!m_composePanel)
         {
            m_composePanel = new StrenthenComposePanel();
         }
         m_composePanel.setData(param1);
         if(!m_composePanel.isPopUp)
         {
            m_composePanel.show();
         }
         m_composePanel.refresh();
      }
      
      public function closeComposePanel() : void
      {
         if(this.m_composePanel && this.m_composePanel.isPopUp)
         {
            this.m_composePanel.hide();
         }
      }
      
      public function openWenZhangSplitPanel(param1:PropBaseData) : void
      {
         if(!m_wenzhangSplitPanel)
         {
            m_wenzhangSplitPanel = new StrenthenSplitPanel();
         }
         m_wenzhangSplitPanel.setData(param1);
         if(!m_wenzhangSplitPanel.isPopUp)
         {
            m_wenzhangSplitPanel.show();
         }
         m_wenzhangSplitPanel.refresh();
      }
      
      public function closeWenZhangSplitPanel() : void
      {
         if(this.m_wenzhangSplitPanel && this.m_wenzhangSplitPanel.isPopUp)
         {
            this.m_wenzhangSplitPanel.hide();
         }
      }
      
      public function openComposeYishiPanel(param1:int) : void
      {
         if(!m_composeYishiPanel)
         {
            m_composeYishiPanel = new MiaoComposePanel();
         }
         m_composeYishiPanel.setData(param1);
         if(!m_composeYishiPanel.isPopUp)
         {
            m_composeYishiPanel.show();
         }
         m_composeYishiPanel.refresh();
      }
      
      public function closeComposeYishiPanel() : void
      {
         if(this.m_composeYishiPanel && this.m_composeYishiPanel.isPopUp)
         {
            this.m_composeYishiPanel.hide();
         }
      }
      
      public function updateYishiCompose() : void
      {
      }
      
      public function openExchangeFairRacePanel(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         if(!m_exchangeFairRacePanel)
         {
            m_exchangeFairRacePanel = new FairRaceExchangePanel();
         }
         m_exchangeFairRacePanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_exchangeFairRacePanel.isPopUp)
         {
            m_exchangeFairRacePanel.show();
         }
         m_exchangeFairRacePanel.refresh();
      }
      
      public function closeExchangeFairRacePanel() : void
      {
         if(this.m_exchangeFairRacePanel && this.m_exchangeFairRacePanel.isPopUp)
         {
            this.m_exchangeFairRacePanel.hide();
         }
      }
      
      public function updateExchangeFairRace(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         if(this.m_exchangeFairRacePanel && this.m_exchangeFairRacePanel.isPopUp)
         {
            m_exchangeFairRacePanel.setData(param1,param2,param3,param4,param5,param6);
            m_exchangeFairRacePanel.refresh();
         }
      }
      
      public function getMentalMethodStrenthenLvlBySlot(param1:int, param2:SoulSlotData) : int
      {
         return param2.ball.mentalMethodLvlList[param1 - 1];
      }
      
      public function getMentalMethodStrenthenSuitLvl(param1:SoulSlotData) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 100;
         var _loc4_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < 9)
         {
            _loc4_ = getMentalMethodStrenthenLvlBySlot(_loc2_,param1);
            if(_loc4_ < _loc3_)
            {
               _loc3_ = _loc4_;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getMentalMethodEntryList(param1:String) : Array
      {
         return this.getMentalMethodData(param1).entryList;
      }
      
      public function getMentalMethodData(param1:String) : MentalMethodData
      {
         var _loc2_:MentalMethodData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.mentalMethodList.length)
         {
            _loc2_ = this.mentalMethodList[_loc3_];
            if(_loc2_ && _loc2_.specId == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function addMentalMethodData(param1:String, param2:int, param3:int, param4:int, param5:Array) : void
      {
         var _loc6_:MentalMethodData = new MentalMethodData();
         _loc6_.specId = param1;
         _loc6_.itemId = param2;
         _loc6_.isWear = param4;
         _loc6_.quality = param3;
         _loc6_.entryList = param5;
         this.mentalMethodList.push(_loc6_);
      }
      
      public function removeMentalMethod(param1:String) : void
      {
         var _loc2_:MentalMethodData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < this.mentalMethodList.length)
         {
            _loc2_ = this.mentalMethodList[_loc3_];
            if(param1 == _loc2_.specId)
            {
               this.mentalMethodList.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function changeMentalMethodEquip(param1:String, param2:int) : void
      {
         var _loc3_:MentalMethodData = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < this.mentalMethodList.length)
         {
            _loc3_ = this.mentalMethodList[_loc4_];
            if(_loc3_.specId == param1)
            {
               _loc3_.isWear = param2;
               break;
            }
            _loc4_++;
         }
      }
      
      public function updateMaterialList() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.updateBagList();
         }
      }
      
      public function getShowMentalMethodList(param1:int = 0) : Array
      {
         var _loc3_:MentalMethodData = null;
         var _loc7_:MentalMethodXmlData = null;
         var _loc5_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < this.mentalMethodList.length)
         {
            _loc3_ = this.mentalMethodList[_loc5_];
            _loc7_ = SoulModel.getInstance().getMentalMethod().getValue(_loc3_.itemId);
            if(_loc3_ && _loc3_.isWear == 0 && _loc7_.slotId == this.selectSlot)
            {
               if(param1 == 0 || _loc3_.quality == param1)
               {
                  _loc2_.push(_loc3_);
               }
            }
            _loc5_++;
         }
         _loc2_.sort(compare);
         if(this.m_panel.getTabIndex() == 1)
         {
            _loc6_ = 0;
            while(_loc6_ < this.materialList.length)
            {
               _loc4_ = this.materialList[_loc6_];
               if(_loc4_)
               {
                  if(param1 == 0 || _loc4_.quality == param1)
                  {
                     _loc2_.push(_loc4_);
                  }
               }
               _loc6_++;
            }
         }
         return _loc2_;
      }
      
      private function compare(param1:MentalMethodData, param2:MentalMethodData) : int
      {
         if(param1.quality == param2.quality)
         {
            return param1.itemId - param2.itemId;
         }
         return param2.quality - param1.quality;
      }
      
      public function getMetarialCount(param1:int) : int
      {
         var _loc2_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < this.materialList.length)
         {
            _loc2_ = this.materialList[_loc4_];
            if(_loc2_ && _loc2_.itemId == param1)
            {
               _loc3_ += _loc2_.curHeapNum;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function selectMentalMethodData(param1:MentalMethodData, param2:Boolean = true) : void
      {
         if(this.m_panel && this.m_panel.isPopUp && param1)
         {
            if(!this.isBatchResolve)
            {
               if(param2)
               {
                  selectData = param1;
               }
               else
               {
                  selectData = null;
               }
            }
            switch(this.m_panel.getTabIndex() - 1)
            {
               case 0:
                  break;
               case 1:
                  this.m_panel.updateSelectReplace(param1);
                  break;
               case 2:
                  this.m_panel.updateSelectResolve(param1,param2);
            }
         }
      }
      
      public function selectBatchResolve(param1:Array) : void
      {
         this.m_panel.selectBatchResolve(param1);
      }
      
      public function checkIsResolve() : Boolean
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            return m_panel.getTabIndex() == 3;
         }
         return false;
      }
      
      public function updateStrenthenInfo() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshStrenthenView(true);
         }
      }
      
      public function playStrenthenEffect(param1:Boolean) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.playStrenthenEffect(param1);
         }
      }
      
      public function updateReplaceInfo() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refreshReplaceView();
            this.m_panel.updateBagList();
         }
      }
      
      public function updateResolveInfo() : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.isBatchResolve = false;
            this.m_panel.refreshResolveView();
            this.m_panel.resetBagPanelTabIndex();
         }
      }
      
      public function getEntryAttrValue(param1:MentalMethodData, param2:int, param3:int = 0) : Number
      {
         var _loc7_:Number = 0;
         var _loc4_:MentalMethodXmlData = SoulModel.getInstance().getMentalMethod().getValue(param1.itemId);
         var _loc5_:MentalMethodAttrXmlData = SoulModel.getInstance().getMentalMethodAttr().getValue(param2);
         var _loc8_:Number = Number(_loc4_.getQualityRate(param1.quality));
         var _loc6_:Number = Number(_loc5_.getLvlGroupAddValue(param3));
         return _loc5_.initialValue * _loc6_ * _loc8_;
      }
      
      public function getMentalMehtodScore(param1:Array = null) : int
      {
         var _loc3_:MentalMethodAttrXmlData = null;
         var _loc7_:int = 0;
         var _loc2_:* = null;
         var _loc9_:* = null;
         var _loc4_:int = 0;
         var _loc8_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Array = [];
         _loc4_ = 1;
         while(_loc4_ < 36)
         {
            _loc3_ = SoulModel.getInstance().getMentalMethodAttr().getValue(_loc4_);
            _loc5_ = SoulDetailAttrControl.getInstance().getAttrByEntryId(_loc4_,false,param1);
            if(_loc5_ > 0)
            {
               _loc8_ += _loc5_ * _loc3_.scoreWeight;
            }
            _loc4_++;
         }
         return int(_loc8_);
      }
      
      public function checkActiveSuitHalo(param1:SoulSlotData, param2:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.ball.mentalMethodLvlList;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] < param2)
            {
               return false;
            }
            _loc4_++;
         }
         return true;
      }
   }
}

