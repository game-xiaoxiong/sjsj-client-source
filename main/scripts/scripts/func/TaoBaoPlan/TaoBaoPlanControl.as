package func.TaoBaoPlan
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TaoBaoPlanControl implements ITween
   {
      
      private static var m_instance:TaoBaoPlanControl;
      
      public var _isTree:Boolean = false;
      
      public var m_growVal:int = 0;
      
      public var m_joinedPeopleNum:int = 0;
      
      public var m_resourceList:Array = [];
      
      public var m_proRewardList:Array = [];
      
      public var m_waterList:Array = [];
      
      public var m_flowerList:Array = [];
      
      public var m_taoziNum:int;
      
      public var m_selectList:Array = [];
      
      public var m_wish:int = 0;
      
      public var m_refreshCount:int = 0;
      
      public var m_taskList:Array = [];
      
      public var m_exchList:Array = [];
      
      public var m_shanziRewardState:int = 0;
      
      public var m_baodiCount:int;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var _alert:Boolean = false;
      
      private var m_panel:TaoBaoPlanPanel;
      
      public var m_selectSouList1:Array = [0,0,0];
      
      public var m_selectSouList2:Array = [0,0,0];
      
      public var m_selectSouList3:Array = [0,0,0];
      
      public var m_selectSouList4:Array = [0,0,0];
      
      public var _isClip:Boolean = false;
      
      private var m_selectPanel:TaoBaoSelectPanel;
      
      private var m_savePanel:TaoBaoSavePanel;
      
      public var selectPic1:int = -1;
      
      public var selectPic2:int = -1;
      
      public var selectPic3:int = -1;
      
      private var m_deltaTime:int = 0;
      
      private var g_rewardArr:Array;
      
      public var g_treeArr:Object;
      
      private var GrowDesc:Array = ["萌芽期","幼苗期","大树期","开花期","收获期"];
      
      private var g_lotteryArr:Array;
      
      public function TaoBaoPlanControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
         this.initTreeConfig();
         this.initLotteryConfig();
      }
      
      public static function getInstance() : TaoBaoPlanControl
      {
         if(!m_instance)
         {
            m_instance = new TaoBaoPlanControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TaoBaoPlanPanel();
         }
         if(!m_panel.isPopUp)
         {
            TaoBaoPlanSend.requestAllData();
            m_panel.show();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openSelectPanel() : void
      {
         if(!m_selectPanel)
         {
            m_selectPanel = new TaoBaoSelectPanel();
         }
         if(!m_selectPanel.isPopUp)
         {
            m_selectPanel.show();
         }
      }
      
      public function updateSelectPanel() : void
      {
         if(m_selectPanel)
         {
            m_selectPanel.update();
         }
      }
      
      public function closeSelectPanel() : void
      {
         if(m_selectPanel && m_selectPanel.isPopUp)
         {
            m_selectPanel.hide();
         }
      }
      
      public function openSavePanel() : void
      {
         if(!m_savePanel)
         {
            m_savePanel = new TaoBaoSavePanel();
         }
         if(!m_savePanel.isPopUp)
         {
            m_savePanel.show();
         }
      }
      
      public function updateSavePanel() : void
      {
         if(m_savePanel)
         {
            m_savePanel.update();
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               _loc3_ = 0;
               while(_loc3_ < this.m_taskList.length)
               {
                  _loc2_ = m_taskList[_loc3_];
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.length)
                  {
                     if(_loc2_[3] > 0)
                     {
                        _loc7_ = DateManage.getInstance().getTime().time / 1000;
                        _loc5_ = int(_loc2_[3] - _loc7_) >= 0;
                     }
                     _loc4_++;
                  }
                  _loc3_++;
               }
               if(this.m_panel && this.m_panel.isPopUp && _loc5_)
               {
                  this.m_panel.updateTime1();
               }
               if(this.m_waterList.length > 0)
               {
                  _loc6_ = true;
               }
               if(this.m_panel && this.m_panel.isPopUp && _loc6_)
               {
                  this.m_panel.updateTime2();
               }
               m_deltaTime = 0;
            }
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTaobaoPlanReward");
         g_rewardArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_rewardArr.push(_loc2_);
            }
         }
      }
      
      public function getRewardDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_rewardArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_rewardArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initTreeConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTaobaoPlan");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_treeArr = _loc2_;
            }
         }
      }
      
      public function getGrowType() : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc3_ = ToNumberArray(g_treeArr["Growup"]);
         var _loc1_:int = 1;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(m_growVal >= _loc3_[_loc2_])
            {
               _loc1_ = _loc2_ + 1;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getGrowTypeName() : String
      {
         var _loc1_:int = this.getGrowType();
         return this.GrowDesc[_loc1_ - 1];
      }
      
      public function getGrowTypeValue() : int
      {
         var _loc1_:int = 0;
         var _loc3_:Array = [];
         _loc3_ = ToNumberArray(g_treeArr["Growup"]);
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _loc3_.length)
         {
            if(m_growVal >= _loc3_[_loc1_])
            {
               if(_loc1_ != _loc3_.length - 1)
               {
                  value = _loc3_[_loc1_ + 1];
               }
               else
               {
                  value = _loc3_[_loc1_];
               }
            }
            _loc1_++;
         }
         return value;
      }
      
      public function getTaskByQuality(param1:int, param2:int) : String
      {
         var _loc3_:Array = [];
         var _loc4_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc4_ = g_treeArr["TaskDes1"];
               break;
            case 1:
               _loc4_ = g_treeArr["TaskDes2"];
               break;
            case 2:
               _loc4_ = g_treeArr["TaskDes3"];
         }
         _loc3_ = _loc4_.split(",");
         return _loc3_[param2 - 1];
      }
      
      private function initLotteryConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTaobaoPlanLottery");
         g_lotteryArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_lotteryArr.push(_loc2_);
            }
         }
      }
      
      public function getLotteryBigReward(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Object = g_lotteryArr[0];
         var _loc5_:Array = StringUtil.extractStringToArrayInArray(_loc3_["BigReward"]);
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(param1 == _loc4_)
            {
               _loc2_ = _loc5_[_loc4_];
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function clearSoulList(param1:*) : void
      {
         switch(param1)
         {
            case 1:
               TaoBaoPlanControl.getInstance().m_selectSouList1 = [0,0,0];
               break;
            case 2:
               TaoBaoPlanControl.getInstance().m_selectSouList2 = [0,0,0];
               break;
            case 3:
               TaoBaoPlanControl.getInstance().m_selectSouList3 = [0,0,0];
               break;
            case 4:
               TaoBaoPlanControl.getInstance().m_selectSouList4 = [0,0,0];
         }
      }
   }
}

