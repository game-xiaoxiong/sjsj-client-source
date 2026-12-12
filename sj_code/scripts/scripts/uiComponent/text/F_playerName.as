package uiComponent.text
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import control.TweenControl;
   import data.ActionData;
   import data.GameData;
   import data.PlayerData;
   import data.equip.SuitDataControl;
   import flash.display.Shape;
   import flash.text.TextField;
   import render.cell.CellGraphicsWrapper;
   import render.cell.ICell;
   import utils.TextFieldUtil;
   
   public class F_playerName extends F_label implements ITween
   {
      
      private var m_showFrame:Boolean;
      
      private var m_shape:Shape;
      
      private var m_cell:ICell;
      
      private var m_data:ActionData;
      
      public function F_playerName(param1:TextField)
      {
         super(param1);
         this.initFrame();
      }
      
      private function initFrame() : void
      {
         this.m_shape = new Shape();
         this.m_shape.visible = false;
         m_text.text = "Name";
         if(Boolean(m_text.parent))
         {
            m_text.parent.addChildAt(this.m_shape,m_text.parent.getChildIndex(m_text));
            this.m_shape.x = m_text.x + m_text.width / 2;
            this.m_shape.y = m_text.y + 18 + 32;
         }
         if(GameData.g_isClassicMode)
         {
            this.m_data = SuitDataControl.getInstance().getNameFrameData(2);
         }
         this.m_cell = new CellGraphicsWrapper(Global.g_ResourcesManager,this.m_shape.graphics,constCFG.PROXY_RESOURCE_PLAYER_OTHER_PART);
         this.m_cell.reset(this.m_data);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_shape.graphics.clear();
         this.m_cell.render(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function set showFrame(param1:Boolean) : void
      {
         this.m_showFrame = param1;
         this.m_shape.visible = this.m_showFrame;
      }
      
      public function update(param1:PlayerData) : void
      {
         if(Boolean(param1) && Boolean(param1.IAmGP))
         {
            m_text.htmlText = TextFieldUtil.getHtmlFont(param1.name);
            m_text.filters = TextFieldUtil.VipBorder;
            this.m_cell.reset(this.m_data);
            this.refresh(0);
            TweenControl.getInstance().addTween(this);
         }
         else if(Boolean(param1))
         {
            m_text.htmlText = TextFieldUtil.getHtmlFont(param1.name,TextFieldUtil.ColorString_White);
            m_text.filters = TextFieldUtil.FontBorder;
            this.m_cell.clear();
            this.m_shape.graphics.clear();
            TweenControl.getInstance().removeTween(this);
         }
         else
         {
            m_text.text = "";
            m_text.filters = TextFieldUtil.FontBorder;
            this.m_cell.clear();
            this.m_shape.graphics.clear();
            TweenControl.getInstance().removeTween(this);
         }
      }
   }
}

