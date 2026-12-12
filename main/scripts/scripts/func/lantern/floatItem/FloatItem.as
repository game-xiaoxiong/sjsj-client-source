package func.lantern.floatItem
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.IroleData;
   import data.PetData;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import func.lantern.FestiveLanternControl;
   import render.role.RidePet;
   
   public class FloatItem
   {
      
      private static const SOUL_LIST:Array = [2011,2010,2010,2011];
      
      private var m_index:int;
      
      private var m_parent:DisplayObjectContainer;
      
      private var m_master:IroleData;
      
      private var m_ridePetData:PetData;
      
      private var m_ridePet:RidePet;
      
      private var m_status:int;
      
      private var m_hasListener:Boolean;
      
      private var m_visible:Boolean;
      
      private var m_speed:Number;
      
      public function FloatItem(param1:DisplayObjectContainer, param2:int)
      {
         super();
         m_index = param2;
         m_parent = param1;
         init();
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get ridePet() : RidePet
      {
         return m_ridePet;
      }
      
      private function init() : void
      {
         m_master = new PlayerData();
         m_master.x = 0;
         m_master.y = 0;
         m_master.speedX = 0;
         m_master.dir = 1;
         m_master.panelDir = 1;
         m_ridePet = new RidePet(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_ridePetData = new PetData();
         m_ridePetData.resetPetData(m_master as PlayerData);
         m_ridePet.reset(m_ridePetData);
      }
      
      public function reset() : void
      {
         var _loc1_:Number = Math.random();
         m_master.y = _loc1_ * 150 + 260;
         m_ridePet.scaleX = _loc1_ * 0.5 + 0.4;
         m_ridePet.scaleY = _loc1_ * 0.5 + 0.4;
         this.speed = 0.08;
         m_status = FloatItemControl.getInstance().getItem();
         m_ridePetData.soulID = SOUL_LIST[m_status];
         this.addListener();
         this.visible = true;
         FloatItemControl.getInstance().resetListIndex();
      }
      
      private function addListener() : void
      {
         if(!m_hasListener)
         {
            m_hasListener = true;
            m_ridePet.buttonMode = true;
            m_ridePet.addEventListener("mouseOver",onOver);
            m_ridePet.addEventListener("mouseOut",onOut);
            m_ridePet.addEventListener("click",onClick);
         }
      }
      
      private function removeListener() : void
      {
         if(m_hasListener)
         {
            m_hasListener = false;
            m_ridePet.buttonMode = false;
            m_ridePet.removeEventListener("mouseOver",onOver);
            m_ridePet.removeEventListener("mouseOut",onOut);
            m_ridePet.removeEventListener("click",onClick);
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         m_master.speedX = 0;
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         m_master.speedX = m_speed;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         switch(m_status)
         {
            case 0:
               FloatItemControl.getInstance().markIndex(m_index);
               this.removeListener();
               FestiveLanternControl.getInstance().requestGetLantern();
               break;
            case 1:
               FloatItemControl.getInstance().markIndex(m_index);
               this.removeListener();
               FestiveLanternControl.getInstance().openPanelSetRiddle();
         }
      }
      
      public function changeStatus(param1:int) : void
      {
         FloatItemControl.getInstance().removeItem(m_status);
         m_status = param1;
         m_ridePetData.soulID = SOUL_LIST[m_status];
         this.speed = 0.2;
      }
      
      public function goOnMoving() : void
      {
         m_master.speedX = m_speed;
         this.addListener();
      }
      
      public function refresh(param1:int) : void
      {
         m_master.x += m_master.speedX * param1;
         if(m_master.x > 1200)
         {
            if(m_status <= 1)
            {
               FloatItemControl.getInstance().removeItem(m_status);
            }
            m_master.x = -100;
            reset();
         }
         else if(m_master.x > 1100)
         {
            this.visible = false;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(m_visible != param1)
         {
            m_visible = param1;
            m_ridePet.showOrHide(param1,m_parent);
         }
      }
      
      public function set x(param1:Number) : void
      {
         m_master.x = param1;
      }
      
      public function set y(param1:Number) : void
      {
         m_master.y = param1;
      }
      
      public function get y() : Number
      {
         return m_master.y;
      }
      
      public function set speed(param1:Number) : void
      {
         m_speed = param1;
         m_master.speedX = param1;
      }
      
      public function set dir(param1:int) : void
      {
         m_master.dir = param1;
      }
   }
}

