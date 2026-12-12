package control.render
{
   import animation.ITween;
   import control.catchCat.CatchCatCheck;
   import control.hurt.IHurtAct;
   import control.skill.ISkillAct;
   import data.GameData;
   import data.IroleData;
   import flash.utils.Dictionary;
   import render.item.Bullet;
   import render.role.Monster;
   import render.role.Player;
   
   public class RenderContainerControl implements IRenderContainerControl
   {
      
      public static var IS_OPEN:Boolean = true;
      
      private static var g_instance:RenderContainerControl;
      
      private var m_containerDicArr:Array;
      
      private var m_itemToContainerDic:Dictionary;
      
      private var m_speedBackUp:String = "0.022732439190725165";
      
      private var m_allSpeed:Number = 1;
      
      public function RenderContainerControl()
      {
         super();
         if(g_instance)
         {
            throw Error("RenderContainerControl 是 单例");
         }
         init();
      }
      
      public static function openOrCloseThis() : void
      {
         IS_OPEN = !IS_OPEN;
      }
      
      public static function getInstance() : RenderContainerControl
      {
         if(!g_instance)
         {
            g_instance = new RenderContainerControl();
         }
         return g_instance;
      }
      
      private function get allSpeed() : Number
      {
         if(String(m_allSpeed / 43.99) != m_speedBackUp)
         {
            CatchCatCheck.checkoutOther("修改系统速度");
            return Number(m_speedBackUp) * 43.99;
         }
         return m_allSpeed;
      }
      
      private function set allSpeed(param1:Number) : void
      {
         m_allSpeed = param1;
         m_speedBackUp = String(m_allSpeed / 43.99);
      }
      
      private function init() : void
      {
         m_containerDicArr = [];
         m_containerDicArr[2] = new Dictionary();
         m_containerDicArr[0] = new Dictionary();
         m_containerDicArr[1] = new Dictionary();
         m_itemToContainerDic = new Dictionary();
      }
      
      public function addTween(param1:ITween, param2:int) : Boolean
      {
         return IS_OPEN && this.addTweenToDic(param1,m_containerDicArr[param2]);
      }
      
      public function removeTween(param1:ITween) : Boolean
      {
         return IS_OPEN && this.realRemoveTween(param1);
      }
      
      private function addTweenToDic(param1:ITween, param2:Dictionary) : Boolean
      {
         if(m_itemToContainerDic[param1])
         {
            return true;
         }
         var _loc3_:IRenderContainer = this.checkContainer(param1,param2);
         if(_loc3_)
         {
            _loc3_.addTween(param1);
            m_itemToContainerDic[param1] = _loc3_;
            return true;
         }
         return false;
      }
      
      private function realRemoveTween(param1:ITween) : Boolean
      {
         if(m_itemToContainerDic[param1])
         {
            (m_itemToContainerDic[param1] as IRenderContainer).removeTween(param1);
            m_itemToContainerDic[param1] = null;
            delete m_itemToContainerDic[param1];
            return true;
         }
         return false;
      }
      
      private function checkContainer(param1:ITween, param2:Dictionary) : IRenderContainer
      {
         var _loc3_:IroleData = null;
         var _loc4_:int = 0;
         if(param1 is Player)
         {
            _loc3_ = (param1 as Player).data;
         }
         else if(param1 is Monster)
         {
            _loc3_ = (param1 as Monster).data;
         }
         else if(param1 is Bullet)
         {
            _loc4_ = (param1 as Bullet).ownerID;
            if(_loc4_ > 0)
            {
               _loc3_ = GameData.g_playerList.getPlayer(_loc4_);
            }
            else
            {
               _loc3_ = GameData.g_monsterList.getMonster(_loc4_);
            }
         }
         else if(param1 is ISkillAct)
         {
            if((param1 as ISkillAct).target)
            {
               _loc3_ = (param1 as ISkillAct).target;
            }
            else if((param1 as ISkillAct).bulletData)
            {
               _loc4_ = int((param1 as ISkillAct).bulletData.sendPlayerID);
               if(_loc4_ > 0)
               {
                  _loc3_ = GameData.g_playerList.getPlayer(_loc4_);
               }
               else
               {
                  _loc3_ = GameData.g_monsterList.getMonster(_loc4_);
               }
            }
         }
         else if(param1 is IHurtAct)
         {
            if((param1 as IHurtAct).roleData)
            {
               _loc3_ = (param1 as IHurtAct).roleData;
            }
         }
         return getContainer(_loc3_,param2);
      }
      
      public function refreshTween(param1:int, param2:int) : void
      {
         for each(var _loc3_:IRenderContainer in this.m_containerDicArr[param2])
         {
            _loc3_.refresh(param1);
         }
         this.checkContainerState(this.m_containerDicArr[param2]);
      }
      
      public function changeAllSpeed(param1:Number) : void
      {
         this.allSpeed = param1;
         for each(var _loc2_:Dictionary in m_containerDicArr)
         {
            for each(var _loc3_:IRenderContainer in _loc2_)
            {
               _loc3_.changeSpeed(param1);
            }
         }
      }
      
      public function changeOneSpeed(param1:IroleData, param2:Number) : void
      {
         for each(var _loc3_:Dictionary in m_containerDicArr)
         {
            this.changeOneDicSpeed(param1,param2,_loc3_);
         }
      }
      
      private function changeOneDicSpeed(param1:IroleData, param2:Number, param3:Dictionary) : void
      {
         var _loc4_:IRenderContainer = this.getContainer(param1,param3);
         if(_loc4_)
         {
            _loc4_.changeSpeed(param2);
         }
      }
      
      private function getContainer(param1:IroleData, param2:Dictionary) : IRenderContainer
      {
         var _loc3_:RoleRenderContainer = null;
         if(param1)
         {
            if(!param2[param1.id])
            {
               _loc3_ = new RoleRenderContainer(param1.id);
               _loc3_.changeSpeed(this.allSpeed);
               param2[param1.id] = _loc3_;
            }
            return param2[param1.id];
         }
         return null;
      }
      
      private function checkContainerState(param1:Dictionary) : void
      {
         var _loc2_:Array = [];
         for each(var _loc3_:RoleRenderContainer in param1)
         {
            if(_loc3_.complete && _loc3_.curSpeed == this.m_allSpeed)
            {
               _loc2_.push(_loc3_);
            }
         }
         for each(_loc3_ in _loc2_)
         {
            this.removeContainer(_loc3_,param1);
         }
      }
      
      private function removeContainer(param1:RoleRenderContainer, param2:Dictionary) : void
      {
         param2[param1.key] = null;
         delete param2[param1.key];
      }
      
      public function getRoleSpeed(param1:IroleData) : Number
      {
         if(!IS_OPEN)
         {
            return 1;
         }
         if(m_containerDicArr[0][param1.id])
         {
            return (m_containerDicArr[0][param1.id] as RoleRenderContainer).curSpeed;
         }
         return this.allSpeed;
      }
   }
}

