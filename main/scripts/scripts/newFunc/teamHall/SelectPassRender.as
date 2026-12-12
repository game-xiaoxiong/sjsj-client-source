package newFunc.teamHall
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class SelectPassRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_passVec:Vector.<SelectPassGrid>;
      
      public function SelectPassRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new SelectPassRender();
      }
      
      private function initUI() : void
      {
         var _loc2_:SelectPassGrid = null;
         var _loc1_:int = 0;
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_SelectPass_Render") as MovieClip;
         m_passVec = new Vector.<SelectPassGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new SelectPassGrid(_loc1_,m_achRender["fla_mcPassGrid" + _loc1_]);
            m_passVec.push(_loc2_);
            _loc1_++;
         }
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      public function updateAchInfo(param1:int) : void
      {
         var _loc4_:SelectPassGrid = null;
         var _loc3_:int = 0;
         var _loc2_:Array = TeamHallControl.getInstance().selectPassList;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = this.m_passVec[_loc3_];
            _loc4_.setData(_loc2_[param1 * 3 + _loc3_]);
            _loc3_++;
         }
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 4;
         measuredWidth = m_achRender.width;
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
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

