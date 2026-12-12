package data
{
   import cfg.staticCFG;
   import control.TimeManage;
   import control.ai.AIManager;
   import control.data.DataMapControl;
   import data.baseData.RolePosData;
   import data.map.MapLayerData;
   import utils.TextFieldUtil;
   
   public class PetData extends PlayerData
   {
      
      public static const aiWalk:int = 1;
      
      public static const aiRun:int = 2;
      
      public static const aiPause:int = 3;
      
      public static const aiAction:int = 4;
      
      public var master:RoleData;
      
      public var aiStatus:int;
      
      public var titleName:String = "";
      
      private var m_isRunTime:Boolean = false;
      
      private var m_isTickCount:Boolean = false;
      
      private var m_sceneScrollSpeed:Number = 0;
      
      public function PetData()
      {
         super();
      }
      
      public function get sceneScrollSpeed() : Number
      {
         return m_sceneScrollSpeed;
      }
      
      public function getPetAiStatus() : void
      {
         var _loc3_:RoleData = master;
         var _loc1_:int = _loc3_.x - this.x;
         var _loc2_:int = _loc3_.y - this.y;
         this.aiStatus = 3;
         if(_loc1_ * _loc1_ + _loc2_ * _loc2_ > 6000)
         {
            if(_loc1_ * _loc1_ + _loc2_ * _loc2_ > 50000)
            {
               this.aiStatus = 2;
            }
            else if(this.aiStatus != 2 && this.aiStatus != 1)
            {
               this.aiStatus = 1;
            }
         }
      }
      
      public function resetPetData(param1:RoleData, param2:String = "", param3:int = 1, param4:int = 0) : void
      {
         this.name = param2;
         this.master = param1;
         this.dir = master.dir;
         this.panelDir = master.panelDir;
         switch(param3 - 1)
         {
            case 0:
               this.x = param1.x;
               this.y = param1.y - 0.01;
               this.id = master.id;
               this.suitBodyId = 0;
               resetActId();
               break;
            case 1:
               if(this.actID == 0)
               {
                  this.actID = 3;
               }
               this.speed = (master as PlayerData).speed;
               this.speedY = (master as PlayerData).speed;
               getPetAiStatus();
               if(desPos == null)
               {
                  this.desPos = new RolePosData();
               }
               desPos.h = master.h;
               desPos.x = master.x;
               desPos.y = master.y;
               AIManager.petMoveAI(this,param4);
               this.y += 0.01;
               this.h = param1.h - 150;
               this.id = master.id;
               this.suitBodyId = 0;
         }
         this.modelId = 2;
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
      }
      
      private function resetActId() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Array = DataMapControl.getInstance().getMapData(staticCFG.g_mapID).layers;
         if(_loc1_.length > 0)
         {
            _loc2_ = (_loc1_[_loc1_.length - 1] as MapLayerData).autoScrollSpeed;
            m_sceneScrollSpeed = _loc2_;
            if(_loc2_ > 0.5)
            {
               this.actID = 3;
               this.panelDir = 1;
               return;
            }
         }
         switch(getMasterActStatus())
         {
            case 0:
               resetToNormal();
               this.actID = 1;
               break;
            case 1:
               resetToNormal();
               this.actID = 1;
               break;
            case 2:
               if(m_isRunTime)
               {
                  this.actID = 3;
                  break;
               }
               this.actID = 1;
               if(!m_isTickCount)
               {
                  m_isTickCount = true;
                  TimeManage.getInstance().add(200,onIsRunTime);
               }
         }
      }
      
      private function resetToNormal() : void
      {
         m_isTickCount = false;
         TimeManage.getInstance().remove(onIsRunTime);
         m_isRunTime = false;
      }
      
      private function getMasterActStatus() : int
      {
         if(Math.abs(this.x - master.x) > 1)
         {
            if(panelDir * (master.x - this.x) < 0)
            {
               return 1;
            }
            return 2;
         }
         return 0;
      }
      
      private function onIsRunTime() : void
      {
         TimeManage.getInstance().remove(onIsRunTime);
         m_isTickCount = false;
         m_isRunTime = true;
      }
      
      override public function getTitleAndName(param1:int) : String
      {
         var _loc2_:String = null;
         if(titleName == "")
         {
            return "";
         }
         _loc2_ = titleName;
         if(master.id == GameData.g_id)
         {
            return TextFieldUtil.getHtmlFont(_loc2_,"00FF00",13);
         }
         return TextFieldUtil.getHtmlFont(_loc2_,"FFFFFF",13);
      }
   }
}

