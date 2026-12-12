package ui.pata
{
   import com.page.IPageItem;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import utils.TextFieldUtil;
   
   public class PageItemPaTaBoard extends Sprite implements IPageItem
   {
      
      private var m_txtFloor:TextField;
      
      private var m_txtName:TextField;
      
      private var m_txtSoulName:TextField;
      
      private var m_txtTime:TextField;
      
      public function PageItemPaTaBoard()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function initUI() : void
      {
         m_txtFloor = new TextField();
         m_txtFloor.width = 20;
         m_txtFloor.mouseEnabled = false;
         m_txtFloor.defaultTextFormat = new TextFormat(null,14,4990464);
         addChild(m_txtFloor);
         m_txtName = new TextField();
         m_txtName.x = 50;
         m_txtName.width = 90;
         m_txtName.autoSize = "center";
         m_txtName.mouseEnabled = false;
         m_txtName.defaultTextFormat = new TextFormat(null,14,4990464);
         addChild(m_txtName);
         m_txtSoulName = new TextField();
         m_txtSoulName.x = 154;
         m_txtSoulName.width = 60;
         m_txtSoulName.autoSize = "center";
         m_txtSoulName.defaultTextFormat = new TextFormat(null,14,4990464);
         m_txtSoulName.mouseEnabled = false;
         addChild(m_txtSoulName);
         m_txtTime = new TextField();
         m_txtTime.x = 234;
         m_txtTime.width = 50;
         m_txtTime.autoSize = "center";
         m_txtTime.defaultTextFormat = new TextFormat(null,14,4990464);
         m_txtTime.mouseEnabled = false;
         addChild(m_txtTime);
      }
      
      public function setData(param1:Object) : void
      {
         if(m_txtFloor == null)
         {
            initUI();
         }
         if(param1.hasOwnProperty("name"))
         {
            m_txtFloor.text = param1.floor;
            m_txtTime.text = param1.time + "秒";
            m_txtSoulName.text = String(param1.soulName).substr(0,param1.soulName.length - 2);
            if(param1.vip)
            {
               m_txtName.htmlText = TextFieldUtil.getHtmlFont(param1.name);
               m_txtName.filters = TextFieldUtil.VipBorder;
            }
            else
            {
               m_txtName.htmlText = param1.name;
               m_txtName.filters = [];
            }
         }
         else
         {
            m_txtFloor.text = param1.floor;
            m_txtName.text = "无";
            m_txtTime.text = "无";
            m_txtSoulName.text = "无";
            m_txtName.filters = [];
         }
         visible = true;
      }
      
      public function clearData() : void
      {
         visible = false;
      }
   }
}

