package newFunc
{
   import cfg.Global;
   import func.doubleMaterial.DoubleMaterialPanel;
   import func.specialReward.SpecialRewardControl;
   import newFunc.wuyiPoster.LaborGloryPanel;
   
   public class ActivityControl
   {
      
      private static var m_instance:ActivityControl;
      
      private var m_panelLaborGlory:LaborGloryPanel;
      
      private var m_doubleMaterialPanel:DoubleMaterialPanel;
      
      public var m_totalCount:int;
      
      public var m_totalCountFM:int;
      
      public var m_rewardList:Array;
      
      public var m_setList:Array;
      
      private var g_rewardArr:Array;
      
      public function ActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : ActivityControl
      {
         if(!m_instance)
         {
            m_instance = new ActivityControl();
         }
         return m_instance;
      }
      
      public function openLaborGloryPanel() : void
      {
         if(!m_panelLaborGlory)
         {
            m_panelLaborGlory = new LaborGloryPanel();
         }
         if(!m_panelLaborGlory.isPopUp)
         {
            m_panelLaborGlory.show();
         }
      }
      
      public function openDoubleMaterialPanel() : void
      {
         if(!m_doubleMaterialPanel)
         {
            m_doubleMaterialPanel = new DoubleMaterialPanel();
         }
         if(!m_doubleMaterialPanel.isPopUp)
         {
            m_doubleMaterialPanel.show();
         }
         ActivitySend.requestDoubleMaterialData();
      }
      
      public function updateDoubleMaterial() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         if(m_doubleMaterialPanel)
         {
            m_doubleMaterialPanel.update();
         }
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = this.getRewardDataById(_loc3_ + 1);
            if(this.m_totalCount >= int(_loc1_["Cnt"]))
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         _loc2_ -= this.m_rewardList.length;
         SpecialRewardControl.getInstance().updateCount(139,_loc2_);
      }
      
      public function closeDoubleMaterial() : void
      {
         if(m_doubleMaterialPanel)
         {
            m_doubleMaterialPanel.hide();
         }
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propDoublePass");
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
   }
}

