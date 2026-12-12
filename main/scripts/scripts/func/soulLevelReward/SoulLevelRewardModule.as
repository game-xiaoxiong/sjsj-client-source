package func.soulLevelReward
{
   import cfg.Global;
   import flash.geom.Point;
   import func.soulLevelReward.forbiddenTask.ForbiddenTaskControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.activity.soulLevelReward.SoulLevelRewardSend;
   import ui.mainUI.tigerTreasureBox.ui.StarFlyAnimationMaker;
   import utils.DateManage;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.flow.FunctionFlowItem;
   
   public class SoulLevelRewardModule
   {
      
      private static var m_instance:SoulLevelRewardModule;
      
      private var m_panel:soulLevelRewardPanel;
      
      private var m_rotateIndex:int;
      
      private var m_index:int;
      
      private var m_soulLevelUpInfo:Array = [];
      
      public function SoulLevelRewardModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例！");
         }
         soulLevelRewardPanel.soulIdList = getSoulIdList();
         for each(var _loc1_:int in soulLevelRewardPanel.soulIdList)
         {
            SoulLevelRewardSend.requestBLSRewardData(_loc1_);
         }
      }
      
      public static function getInstance() : SoulLevelRewardModule
      {
         if(!m_instance)
         {
            m_instance = new SoulLevelRewardModule();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new soulLevelRewardPanel();
         }
         soulLevelRewardPanel.soulIdList = getSoulIdList();
         for each(var _loc1_:int in soulLevelRewardPanel.soulIdList)
         {
            SoulLevelRewardSend.requestBLSRewardData(_loc1_);
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function refreshPanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.update();
         }
      }
      
      public function openToPageBySoul(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new soulLevelRewardPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.openToPageBySoulId(param1);
      }
      
      public function startRotate(param1:Point, param2:int) : void
      {
         m_index = param2;
         if(param2 < 1 || param2 > 10)
         {
            return;
         }
         if(param2 < 6)
         {
            m_rotateIndex = 0;
         }
         else if(param2 < 9)
         {
            m_rotateIndex = 1;
         }
         else
         {
            m_rotateIndex = 2;
         }
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.prepareRotate();
         }
         var _loc4_:AnimationFlowContainer = StarFlyAnimationMaker.getFlyAnimation(param1,new Point(596,440 - 78 * m_rotateIndex),1);
         var _loc3_:FunctionFlowItem = new FunctionFlowItem();
         _loc3_.pushFunction(rotate);
         _loc4_.addFlow(2,_loc3_);
         _loc4_.start();
      }
      
      private function rotate() : void
      {
         SoulLevelRewardSend.requestGetBLSReward(m_panel.getCurSoulId(),m_index * 10);
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.startRotate(m_rotateIndex);
         }
      }
      
      public function getSoulRewardInfo(param1:int) : Array
      {
         if(m_soulLevelUpInfo)
         {
            return m_soulLevelUpInfo[param1];
         }
         return null;
      }
      
      public function receiveBLSInfo(param1:int, param2:int, param3:Array) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!checkOnline(param1))
         {
            return;
         }
         var _loc5_:Array = [];
         _loc5_[0] = param2;
         _loc4_ = 1;
         while(_loc4_ <= 10)
         {
            _loc6_ = (param2 >= _loc4_ * 10 ? 1 : 0) + (param3[_loc4_ * 10] == 1 ? 1 : 0);
            _loc5_[_loc4_] = _loc6_;
            _loc4_++;
         }
         m_soulLevelUpInfo[param1] = _loc5_;
         if(SoulLevelRewardModule.getInstance().resetSpecialNum() == 0 && ForbiddenTaskControl.getInstance().resetSpecialNum() == 0)
         {
            SpecialRewardControl.getInstance().updateCount(15,0);
         }
         this.refreshPanel();
      }
      
      private function checkOnline(param1:int) : Boolean
      {
         for each(var _loc2_:int in soulLevelRewardPanel.soulIdList)
         {
            if(param1 == _loc2_)
            {
               return true;
            }
         }
         return false;
      }
      
      public function resetSpecialNum() : int
      {
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         for(var _loc5_:String in m_soulLevelUpInfo)
         {
            _loc3_ = m_soulLevelUpInfo[int(_loc5_)];
            _loc1_ = 0;
            _loc2_ = 1;
            while(_loc2_ <= 10)
            {
               _loc4_ = int(_loc3_[_loc2_]);
               if(_loc4_ == 1)
               {
                  _loc1_++;
               }
               _loc2_++;
            }
            if(_loc1_ > 0)
            {
               SpecialRewardControl.getInstance().updateCount(15,_loc1_,int(_loc5_));
               return _loc1_;
            }
         }
         return 0;
      }
      
      private function getSoulIdList() : Array
      {
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulUp");
         var _loc7_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc6_ = int(_loc2_["SoulId"]);
               _loc4_ = int(_loc2_["Begin"]);
               _loc5_ = int(_loc2_["End"]);
               if(_loc7_ >= _loc4_ && _loc7_ < _loc5_)
               {
                  _loc1_.push(_loc6_);
                  return _loc1_;
               }
            }
         }
         return null;
      }
   }
}

